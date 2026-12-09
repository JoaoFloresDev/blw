import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/app_localizations.dart';
import '../main.dart';
import '../providers/premium_provider.dart';
import '../services/analytics_service.dart';
import '../services/screen_view_observer.dart';

// MARK: - Public helpers

/// `offer` sells premium. `owned` is the same screen opened by someone who
/// already has it: no plans, no purchase, no restore.
enum PaywallMode { offer, owned }

/// Presents the paywall as a full-screen modal. Returns true if the user
/// became premium while it was open. [source] tags the funnel entry point
/// on every analytics event this paywall emits.
Future<bool> showPaywall(
  BuildContext context, {
  String source = 'unknown',
  PaywallMode mode = PaywallMode.offer,
}) async {
  await Navigator.of(context, rootNavigator: true).push(
    CupertinoPageRoute(
      settings: RouteSettings(
        name: mode == PaywallMode.owned
            ? ScreenNames.premiumStatus
            : ScreenNames.paywall,
      ),
      fullscreenDialog: true,
      builder: (_) => _PaywallPage(source: source, mode: mode),
    ),
  );
  if (!context.mounted) return false;
  return context.read<PremiumProvider>().isPremium;
}

/// Runs [onUnlocked] if the user is premium, otherwise shows the paywall
/// first and runs it only if the user converts.
class PremiumGate {
  static Future<void> guard(
    BuildContext context, {
    required VoidCallback onUnlocked,
    String source = 'unknown',
  }) async {
    final premium = context.read<PremiumProvider>();
    if (premium.isPremium) {
      onUnlocked();
      return;
    }
    HapticFeedback.lightImpact();
    final unlocked = await showPaywall(context, source: source);
    if (unlocked && context.mounted) onUnlocked();
  }
}

/// Small "PRO" badge to mark locked features in the UI.
class ProBadge extends StatelessWidget {
  const ProBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF9500), Color(0xFFFFB340)],
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(CupertinoIcons.lock_fill, size: 10, color: Colors.white),
          SizedBox(width: 3),
          Text(
            'PRO',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

/// Gold "PREMIUM ACTIVE" pill shown to subscribers. With [onTap] it becomes a
/// button with a 44pt touch target around the pill.
class PremiumActiveTag extends StatelessWidget {
  final VoidCallback? onTap;

  const PremiumActiveTag({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pill = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFE08A), Color(0xFFF5C451)],
        ),
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.workspace_premium_rounded,
            size: 13,
            color: _tagText,
          ),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              l10n.premiumActiveTag,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.3,
                color: _tagText,
              ),
            ),
          ),
        ],
      ),
    );

    final tap = onTap;
    if (tap == null) {
      return Semantics(
        identifier: 'premium.activeTag',
        label: l10n.premiumActiveTitle,
        excludeSemantics: true,
        child: pill,
      );
    }
    return Semantics(
      identifier: 'premium.activeTag',
      label: l10n.premiumActiveTagHint,
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          tap();
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
          child: Align(
            alignment: Alignment.centerLeft,
            widthFactor: 1,
            child: pill,
          ),
        ),
      ),
    );
  }

  static const Color _tagText = Color(0xFF5A3B00);
}

// MARK: - Standalone page wrapper

class _PaywallPage extends StatelessWidget {
  final String source;
  final PaywallMode mode;

  const _PaywallPage({required this.source, required this.mode});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B9A43),
      body: PaywallView(
        source: source,
        mode: mode,
        onClose: () => Navigator.of(context).maybePop(),
      ),
    );
  }
}

// MARK: - Reusable paywall content

/// The paywall body. Reused as a standalone modal page and as the final
/// onboarding step. [onClose] is called when the user dismisses or after a
/// successful purchase.
class PaywallView extends StatefulWidget {
  /// A paywall (not the owned page) appeared in this process: the 5th-open suggestion
  /// modal waits for the next open.
  static bool shownThisLaunch = false;

  final VoidCallback onClose;
  final bool isOnboarding;
  final String source;
  final PaywallMode mode;

  const PaywallView({
    super.key,
    required this.onClose,
    this.isOnboarding = false,
    this.source = 'unknown',
    this.mode = PaywallMode.offer,
  });

  @override
  State<PaywallView> createState() => _PaywallViewState();
}

class _PaywallViewState extends State<PaywallView> with WidgetsBindingObserver {
  /// How long after an abandon we keep watching where the user goes.
  static const Duration _abandonWatchWindow = Duration(seconds: 20);

  /// Frozen on open: a purchase made here must not turn the selling screen
  /// into the owned one underneath the user.
  late final PaywallMode _mode = widget.mode;
  bool get _isOwned => _mode == PaywallMode.owned;

  bool _yearlySelected = true;
  bool _wasPremium = false;

  /// Set when the user taps the CTA here: purchase_success is only logged
  /// for a purchase started on this screen.
  bool _purchaseStartedHere = false;
  int _seenAbandonCount = 0;
  bool _awaitingAbandonOutcome = false;
  Timer? _abandonTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final premium = context.read<PremiumProvider>();
    _wasPremium = premium.isPremium;
    _seenAbandonCount = premium.abandonCount;
    if (_isOwned) {
      // Not paywall_shown: that counts people asked to buy, and a subscriber
      // looking at what they have would inflate the funnel.
      AnalyticsService.featureUsed('premium_owned_view', source: widget.source);
      return;
    }
    // Logged here (not in showPaywall) so the onboarding paywall, which embeds
    // this view directly without the modal helper, is counted too.
    AnalyticsService.paywallShown(widget.source);
    PaywallView.shownThisLaunch = true;
    if (!premium.isLoading && !premium.hasProducts) {
      // Shown without prices: the launch load failed (offline, store down).
      AnalyticsService.paywallProductsFailed('not_loaded', source: widget.source);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _abandonTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _resolveAbandonOutcome('left_app');
    }
  }

  // MARK: - Post-abandon tracking
  void _watchAbandonOutcome() {
    _awaitingAbandonOutcome = true;
    _abandonTimer?.cancel();
    _abandonTimer = Timer(_abandonWatchWindow, () {
      _resolveAbandonOutcome('stayed_on_paywall');
    });
  }

  void _resolveAbandonOutcome(String outcome) {
    if (!_awaitingAbandonOutcome) return;
    _awaitingAbandonOutcome = false;
    _abandonTimer?.cancel();
    AnalyticsService.postAbandonOutcome(outcome, widget.source);
  }

  // MARK: - Actions
  ProductDetails? _selectedProduct(PremiumProvider premium) =>
      _yearlySelected ? premium.yearlyProduct : premium.weeklyProduct;

  Future<void> _purchase(PremiumProvider premium) async {
    final product = _selectedProduct(premium);
    if (product == null) {
      AnalyticsService.paywallProductsFailed(
        'unavailable_on_tap',
        source: widget.source,
      );
      _showUnavailable();
      return;
    }
    _resolveAbandonOutcome('retried');
    AnalyticsService.purchaseStarted(
      _yearlySelected ? 'yearly' : 'weekly',
      widget.source,
    );
    HapticFeedback.mediumImpact();
    _purchaseStartedHere = true;
    await premium.buy(product);
  }

  Future<void> _restore(PremiumProvider premium) async {
    if (premium.isRestoring) return;
    HapticFeedback.selectionClick();
    // Captured up front: a successful restore closes this screen before the
    // answer is shown.
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    final restored = await premium.restore();
    if (restored) AnalyticsService.purchaseRestored();
    messenger.showSnackBar(
      SnackBar(
        content: Text(restored ? l10n.restoreSuccess : l10n.restoreNone),
      ),
    );
  }

  void _showUnavailable() {
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.purchaseUnavailable)));
  }

  void _manageSubscription() {
    HapticFeedback.selectionClick();
    AnalyticsService.featureUsed(
      'manage_subscription',
      source: ScreenNames.premiumStatus,
    );
    _openUrl(_manageSubscriptionsUrl);
  }

  void _rateApp() {
    HapticFeedback.selectionClick();
    AnalyticsService.featureUsed('rate_app', source: ScreenNames.premiumStatus);
    _openUrl(_writeReviewUrl);
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  // MARK: - View
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final premium = context.watch<PremiumProvider>();

    // A new abandon landed while this paywall is visible — start watching
    // where the user goes next (retry, close, background, or stay).
    if (premium.abandonCount > _seenAbandonCount) {
      _seenAbandonCount = premium.abandonCount;
      _watchAbandonOutcome();
    }

    // Auto-dismiss once the purchase lands. Only the selling screen reacts:
    // the owned one already is the premium state. A restore is logged by
    // _restore as purchase_restored, never as a new sale.
    if (!_isOwned && premium.isPremium && !_wasPremium) {
      _wasPremium = true;
      // Only a purchase started on this screen counts as a sale — never an
      // unlock that arrived on its own (renewal or entitlement replay).
      if (_purchaseStartedHere && premium.unlockedByUserPurchase) {
        AnalyticsService.purchaseSuccess(widget.source);
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        HapticFeedback.heavyImpact();
        widget.onClose();
      });
    }

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3FD168), Color(0xFF2BB554), Color(0xFF1B9A43)],
        ),
      ),
      child: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Never scrolls (lab rule 08/12/2026): on short phones the
                // hero + benefits shrink to fit instead.
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.topCenter,
                        child: SizedBox(
                          width: constraints.maxWidth - 48,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const SizedBox(height: 4),
                              _buildHero(l10n),
                              const SizedBox(height: 26),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.10),
                                  borderRadius: BorderRadius.circular(22),
                                ),
                                child: _buildFeatures(l10n),
                              ),
                              const SizedBox(height: 12),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (_isOwned)
                  _buildOwnedFooter(l10n)
                else ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: _buildPlans(l10n, premium),
                  ),
                  _buildFooter(l10n, premium),
                ],
              ],
            ),
            _buildCloseRow(),
          ],
        ),
      ),
    );
  }

  Widget _buildCloseRow() {
    return Positioned(
      top: 0,
      left: 0,
      child: CupertinoButton(
        padding: const EdgeInsets.all(16),
        onPressed: () {
          HapticFeedback.selectionClick();
          _resolveAbandonOutcome('closed_paywall');
          if (!_isOwned && !context.read<PremiumProvider>().isPremium) {
            AnalyticsService.paywallDismissed(widget.source);
          }
          widget.onClose();
        },
        child: Semantics(
          identifier: 'paywall.close',
          label: MaterialLocalizations.of(context).closeButtonLabel,
          button: true,
          excludeSemantics: true,
          child: Icon(
            CupertinoIcons.xmark,
            color: Colors.white.withValues(alpha: 0.85),
            size: 22,
          ),
        ),
      ),
    );
  }

  Widget _buildHero(AppLocalizations l10n) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 112,
              height: 112,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.13),
                shape: BoxShape.circle,
              ),
            ),
            Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.20),
                shape: BoxShape.circle,
              ),
            ),
            Image.asset(
              'assets/images/paywall_hero.png',
              width: 108,
              height: 108,
              fit: BoxFit.contain,
            ),
          ],
        ),
        if (_isOwned) ...[const SizedBox(height: 10), const PremiumActiveTag()],
        const SizedBox(height: 10),
        Text(
          _isOwned ? l10n.premiumActiveTitle : l10n.paywallTitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          _isOwned ? l10n.premiumOwnedSubtitle : l10n.paywallSubtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white.withValues(alpha: 0.92),
            height: 1.4,
            letterSpacing: -0.2,
          ),
        ),
      ],
    );
  }

  Widget _buildFeatures(AppLocalizations l10n) {
    final features = [
      (CupertinoIcons.book_fill, l10n.paywallFeature2),
      (CupertinoIcons.doc_text_fill, l10n.paywallFeature1),
      (CupertinoIcons.camera_fill, l10n.paywallFeature3),
    ];
    return Column(
      children: features.map((f) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(f.$1, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  f.$2,
                  // w700 (was w600): João 09/12/2026 asked for a heavier
                  // benefits list.
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -0.3,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  /// Weekly-equivalent price string for the yearly plan (e.g. "$0.38"),
  /// derived from the store's raw price when available.
  String _yearlyPerWeek(PremiumProvider premium) {
    final product = premium.yearlyProduct;
    if (product != null && product.rawPrice > 0) {
      final perWeek = product.rawPrice / 52;
      return '${product.currencySymbol}${perWeek.toStringAsFixed(2)}';
    }
    return '\$0.38';
  }


  Widget _buildPlans(AppLocalizations l10n, PremiumProvider premium) {
    final weekly = premium.weeklyProduct?.price ?? '\$1';
    final yearly = premium.yearlyProduct?.price ?? '\$20';
    return Column(
      children: [
        _PlanCard(
          identifier: 'paywall.plan.yearly',
          title: l10n.planYearly,
          price: yearly,
          period: l10n.weeklyEquivalent(_yearlyPerWeek(premium)),
          // Centered pill on the card's top edge, as in Voice Scroll's
          // PaywallKit hero card (João 08/12/2026).
          badge: l10n.bestValueBadge,
          subtitle: null,
          selected: _yearlySelected,
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() => _yearlySelected = true);
          },
        ),
        const SizedBox(height: 8),
        _PlanCard(
          identifier: 'paywall.plan.weekly',
          title: l10n.planWeekly,
          price: weekly,
          period: l10n.perWeek,
          badge: null,
          subtitle: null,
          selected: !_yearlySelected,
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() => _yearlySelected = false);
          },
        ),
      ],
    );
  }

  Widget _buildFooter(AppLocalizations l10n, PremiumProvider premium) {
    final ctaLabel = l10n.continueButton;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            identifier: 'paywall.purchase',
            label: ctaLabel,
            button: true,
            excludeSemantics: true,
            child: GestureDetector(
              onTap: premium.purchasePending ? null : () => _purchase(premium),
              child: _primaryButton(
                child: premium.purchasePending
                    ? const CupertinoActivityIndicator(color: Color(0xFF1B9A43))
                    : Text(
                        ctaLabel,
                        textAlign: TextAlign.center,
                        style: _primaryButtonText,
                      ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          _linksRow([
            _footerLink(
              identifier: 'paywall.restore',
              label: l10n.restorePurchases,
              loadingLabel: l10n.restoringPurchases,
              loading: premium.isRestoring,
              onTap: () => _restore(premium),
            ),
            _footerLink(
              identifier: 'paywall.privacy',
              label: l10n.privacyPolicy,
              onTap: () => _openUrl(_privacyUrl),
            ),
            _footerLink(
              identifier: 'paywall.terms',
              label: l10n.termsOfUse,
              onTap: () => _openUrl(_termsUrl),
            ),
          ]),
        ],
      ),
    );
  }

  /// Someone who already paid and came back to this screen is the right
  /// person to ask for a review, so that is the only button. Managing the
  /// plan sits in the links row, where restore is on the selling screen.
  Widget _buildOwnedFooter(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            identifier: 'paywall.rate',
            label: l10n.rateApp,
            button: true,
            excludeSemantics: true,
            child: GestureDetector(
              onTap: _rateApp,
              child: _primaryButton(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      CupertinoIcons.star_fill,
                      size: 18,
                      color: Color(0xFF1B9A43),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        l10n.rateApp,
                        textAlign: TextAlign.center,
                        style: _primaryButtonText,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          _linksRow([
            _footerLink(
              identifier: 'paywall.manageSubscription',
              label: l10n.manageSubscription,
              onTap: _manageSubscription,
            ),
            _footerLink(
              identifier: 'paywall.privacy',
              label: l10n.privacyPolicy,
              onTap: () => _openUrl(_privacyUrl),
            ),
            _footerLink(
              identifier: 'paywall.terms',
              label: l10n.termsOfUse,
              onTap: () => _openUrl(_termsUrl),
            ),
          ]),
        ],
      ),
    );
  }

  Widget _primaryButton({required Widget child}) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 56),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: child,
    );
  }

  static const TextStyle _primaryButtonText = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: Color(0xFF1B9A43),
  );

  /// Links separated by dots; wraps to a second line instead of truncating.
  Widget _linksRow(List<Widget> links) {
    final children = <Widget>[];
    for (var i = 0; i < links.length; i++) {
      if (i > 0) children.add(_footerDot());
      children.add(links[i]);
    }
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: children,
    );
  }

  Widget _footerLink({
    required String identifier,
    required String label,
    required VoidCallback onTap,
    String? loadingLabel,
    bool loading = false,
  }) {
    final style = TextStyle(
      fontSize: 12,
      color: Colors.white.withValues(alpha: 0.85),
      fontWeight: FontWeight.w500,
    );
    return Semantics(
      identifier: identifier,
      label: loading ? (loadingLabel ?? label) : label,
      button: true,
      enabled: !loading,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: loading ? null : onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
          child: Center(
            widthFactor: 1,
            child: loading
                ? Stack(
                    alignment: Alignment.center,
                    children: [
                      // Keeps the link's width so the row doesn't jump.
                      Opacity(opacity: 0, child: Text(label, style: style)),
                      const CupertinoActivityIndicator(
                        radius: 8,
                        color: Colors.white,
                      ),
                    ],
                  )
                : Text(label, textAlign: TextAlign.center, style: style),
          ),
        ),
      ),
    );
  }

  Widget _footerDot() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        '·',
        style: TextStyle(
          color: Colors.white.withValues(alpha: 0.6),
          fontSize: 12,
        ),
      ),
    );
  }

  static const String _privacyUrl =
      'https://drive.google.com/file/d/147xkp4cekrxhrBYZnzV-J4PzCSqkix7t/view?usp=sharing';
  static const String _termsUrl =
      'https://www.apple.com/legal/internet-services/itunes/dev/stdeula/';
  static const String _manageSubscriptionsUrl =
      'https://apps.apple.com/account/subscriptions';
  static const String _writeReviewUrl =
      'https://apps.apple.com/app/id6758321287?action=write-review';
}

// MARK: - Plan card

class _PlanCard extends StatelessWidget {
  final String identifier;
  final String title;
  final String price;
  final String period;
  final String? badge;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;

  const _PlanCard({
    required this.identifier,
    required this.title,
    required this.price,
    required this.period,
    required this.badge,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color cardColor = selected
        ? Colors.white.withValues(alpha: 0.28)
        : Colors.white.withValues(alpha: 0.12);
    const Color titleColor = Colors.white;
    const Color priceColor = Colors.white;
    final Color subtitleColor = Colors.white.withValues(alpha: 0.95);
    final Color periodColor = Colors.white.withValues(alpha: 0.85);
    final Color checkColor = selected
        ? Colors.white
        : Colors.white.withValues(alpha: 0.7);
    final Color borderColor = selected
        ? Colors.white
        : Colors.white.withValues(alpha: 0.35);

    return Semantics(
      identifier: identifier,
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedScale(
          scale: selected ? 1.0 : 0.94,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutBack,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              _buildCard(
                cardColor: cardColor,
                borderColor: borderColor,
                checkColor: checkColor,
                titleColor: titleColor,
                priceColor: priceColor,
                subtitleColor: subtitleColor,
                periodColor: periodColor,
              ),
              if (badge != null)
                Positioned(top: -14, child: _buildBadge(badge!)),
            ],
          ),
        ),
      ),
    );
  }

  // MARK: - Subviews
  /// "Best value" pill centered on the card's top edge, half over the border
  /// (proportions of PaywallKit's ThemedPaywallHeroCard saving badge).
  Widget _buildBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: Colors.black.withValues(alpha: 0.18)),
      ),
      child: Text(
        text,
        maxLines: 1,
        // 14pt (was 12): João 09/12/2026, "aumenta um pouco a fonte da tag".
        style: const TextStyle(
          fontSize: 14,
          height: 1.15,
          fontWeight: FontWeight.w900,
          color: Colors.white,
          letterSpacing: 0.2,
        ),
      ),
    );
  }

  Widget _buildCard({
    required Color cardColor,
    required Color borderColor,
    required Color checkColor,
    required Color titleColor,
    required Color priceColor,
    required Color subtitleColor,
    required Color periodColor,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.fromLTRB(14, badge != null ? 17 : 10, 14, 10),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: selected ? 2 : 1),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.12),
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ]
            : null,
      ),
      child: Row(
        children: [
          Icon(
            selected
                ? CupertinoIcons.checkmark_circle_fill
                : CupertinoIcons.circle,
            color: checkColor,
            size: 24,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: titleColor,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: TextStyle(
                      fontSize: 13,
                      color: subtitleColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                price,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: priceColor,
                  letterSpacing: -0.4,
                ),
              ),
              Text(period, style: TextStyle(fontSize: 12, color: periodColor)),
            ],
          ),
        ],
      ),
    );
  }
}
