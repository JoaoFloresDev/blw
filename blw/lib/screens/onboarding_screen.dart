import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../l10n/app_localizations.dart';
import '../main.dart';
import '../services/analytics_service.dart';
import '../services/storage_service.dart';
import '../widgets/paywall_view.dart';
import '../services/screen_view_observer.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onComplete;

  const OnboardingScreen({super.key, required this.onComplete});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  // MARK: - Constants
  static const int _featurePageCount = 4;
  static const int _safetyPageIndex = 3;

  // MARK: - Properties
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // MARK: - Lifecycle
  @override
  void initState() {
    super.initState();
    AnalyticsService.onboardingStepViewed(0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // MARK: - Actions
  void _nextPage() {
    if (_currentPage < _featurePageCount - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _openPaywall();
    }
  }

  /// Horizontal slide with the native iOS feel — fast start, long gentle
  /// deceleration (Cupertino's linearToEaseOut) and a soft parallax on the
  /// screen underneath — but without the Cupertino edge shadow, which reads
  /// as a dark band between two identical green screens.
  static Route<T> _slideRoute<T>(WidgetBuilder builder, {String? name}) {
    return PageRouteBuilder<T>(
      // Named so the screen_view observer can report it.
      settings: RouteSettings(name: name),
      // Non-opaque so the widgets BENEATH stay mounted while this route is on
      // top — the pre-warmed home under the paywall depends on it (an opaque
      // route lets the framework unmount everything underneath).
      opaque: false,
      transitionDuration: const Duration(milliseconds: 700),
      reverseTransitionDuration: const Duration(milliseconds: 650),
      pageBuilder: (context, animation, secondaryAnimation) => builder(context),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final slideIn = Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Curves.linearToEaseOut,
          reverseCurve: Curves.easeInToLinear,
        ));
        // When another _slideRoute is pushed on top, drift left underneath.
        final slideUnder = Tween<Offset>(
          begin: Offset.zero,
          end: const Offset(-0.3, 0),
        ).animate(CurvedAnimation(
          parent: secondaryAnimation,
          curve: Curves.linearToEaseOut,
          reverseCurve: Curves.easeInToLinear,
        ));
        return SlideTransition(
          position: slideUnder,
          child: SlideTransition(position: slideIn, child: child),
        );
      },
    );
  }

  void _openPaywall() {
    Navigator.of(context).push(
      _slideRoute(
        name: ScreenNames.paywall,
        (routeContext) => Scaffold(
          backgroundColor: const Color(0xFF1B9A43),
          body: PaywallView(
            isOnboarding: true,
            source: 'onboarding',
            onClose: () => _closePaywall(routeContext),
          ),
        ),
      ),
    );
    // Pre-warm the home: once the entry transition settles, swap the wrapper
    // BENEATH the paywall to MainTabScreen (invisible, fully built). Closing
    // then just pops — the paywall slides away revealing a warm home, with
    // none of the first-build jank that made the exit stutter.
    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted) widget.onComplete();
    });
  }

  /// Paywall close = reverse horizontal slide revealing the pre-built home.
  void _closePaywall(BuildContext routeContext) {
    Navigator.of(routeContext).pop();
    AnalyticsService.onboardingCompleted();
    StorageService.setOnboardingComplete();
  }

  /// Closing the onboarding paywall moves FORWARD: home slides in with the
  /// native horizontal push (not a pop back to the last onboarding page),
  /// and the whole onboarding/paywall stack is cleared. AppWrapper's
  /// onComplete callback is intentionally not used here — the wrapper route
  /// is removed from the stack; next launch reads the persisted flag.
  void _completeOnboarding(BuildContext routeContext) {
    // Push FIRST so the transition starts on the tap frame; bookkeeping
    // (analytics + prefs write) runs right after, off the critical path.
    Navigator.of(routeContext).pushAndRemoveUntil(
      _slideRoute((_) => const MainTabScreen(), name: ScreenNames.tabHost),
      (route) => false,
    );
    AnalyticsService.onboardingCompleted();
    StorageService.setOnboardingComplete();
  }

  // MARK: - View
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final pages = [
      _OnboardingPageData(
        icon: CupertinoIcons.heart_fill,
        image: 'assets/images/onb1.png',
        title: l10n.onboardingTitle1,
        description: l10n.onboardingDesc1,
      ),
      _OnboardingPageData(
        icon: CupertinoIcons.leaf_arrow_circlepath,
        image: 'assets/images/onb2.png',
        title: l10n.onboardingTitle2,
        description: l10n.onboardingDesc2,
      ),
      _OnboardingPageData(
        icon: CupertinoIcons.camera_fill,
        image: 'assets/images/onb3.png',
        title: l10n.onboardingTitle3,
        description: l10n.onboardingDesc3,
      ),
      _OnboardingPageData(
        icon: CupertinoIcons.shield_lefthalf_fill,
        title: l10n.onboardingTitle4,
        description: l10n.onboardingDesc4,
        bullets: l10n.getList('onboardingSafetyItem'),
        ctaLabel: l10n.onboardingSafetyCta,
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF1FA047),
      body: PageView.builder(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (index) {
          AnalyticsService.onboardingStepViewed(index);
          // Seeing the safety page here replaces the one-time sheet shown to
          // users who onboarded before it existed.
          if (index == _safetyPageIndex) StorageService.setSafetyIntroSeen();
          setState(() => _currentPage = index);
        },
        itemCount: pages.length,
        itemBuilder: (context, index) {
          return _OnboardingFeaturePage(
            key: ValueKey(index),
            data: pages[index],
            pageIndex: index,
            pageCount: _featurePageCount,
            onNext: _nextPage,
            onSkip: () => _completeOnboarding(context),
            l10n: l10n,
          );
        },
      ),
    );
  }
}

// MARK: - Feature page (AppLock style, green palette)

class _OnboardingFeaturePage extends StatefulWidget {
  final _OnboardingPageData data;
  final int pageIndex;
  final int pageCount;
  final VoidCallback onNext;
  final VoidCallback onSkip;
  final AppLocalizations l10n;

  const _OnboardingFeaturePage({
    super.key,
    required this.data,
    required this.pageIndex,
    required this.pageCount,
    required this.onNext,
    required this.onSkip,
    required this.l10n,
  });

  @override
  State<_OnboardingFeaturePage> createState() => _OnboardingFeaturePageState();
}

class _OnboardingFeaturePageState extends State<_OnboardingFeaturePage>
    with TickerProviderStateMixin {
  // MARK: - Animation State
  bool _showIcon = false;
  bool _showTitle = false;
  bool _showDescription = false;
  bool _showButton = false;
  bool _isButtonPressed = false;

  late final AnimationController _pulseController;

  // MARK: - Lifecycle
  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _startEntrance();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _startEntrance() {
    _stagger(0, () => _showIcon = true);
    _stagger(120, () => _showTitle = true);
    _stagger(240, () => _showDescription = true);
    _stagger(400, () => _showButton = true);
  }

  void _stagger(int ms, VoidCallback apply) {
    Future.delayed(Duration(milliseconds: ms), () {
      if (!mounted) return;
      setState(apply);
    });
  }

  // MARK: - View
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF3FD168),
            Color(0xFF2BB554),
            Color(0xFF1B9A43),
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 44),
            Expanded(child: _buildContent()),
            _buildButton(),
            const SizedBox(height: 20),
            _buildIndicator(),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }

  // MARK: - Subviews
  Widget _buildContent() {
    final compact = widget.data.bullets.isNotEmpty;
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: _buildContentColumn(compact),
        ),
      ),
    );
  }

  Widget _buildContentColumn(bool compact) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildIcon(compact: compact),
        SizedBox(height: compact ? 28 : 44),
        AnimatedSlide(
          offset: _showTitle ? Offset.zero : const Offset(0, 0.15),
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOut,
          child: AnimatedOpacity(
            opacity: _showTitle ? 1 : 0,
            duration: const Duration(milliseconds: 500),
            child: Text(
              widget.data.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 29,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
                color: Colors.white,
                height: 1.2,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        AnimatedSlide(
          offset: _showDescription ? Offset.zero : const Offset(0, 0.15),
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOut,
          child: AnimatedOpacity(
            opacity: _showDescription ? 1 : 0,
            duration: const Duration(milliseconds: 500),
            child: Column(
              children: [
                if (compact) ...[
                  _buildBullets(),
                  const SizedBox(height: 16),
                ],
                Text(
                  widget.data.description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: compact ? 15 : 17,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withValues(alpha: 0.92),
                    height: 1.5,
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildBullets() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final bullet in widget.data.bullets)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(
                      CupertinoIcons.checkmark_circle_fill,
                      size: 18,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      bullet,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        height: 1.4,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildIcon({bool compact = false}) {
    final outer = compact ? 150.0 : 196.0;
    final inner = compact ? 124.0 : 164.0;
    return AnimatedOpacity(
      opacity: _showIcon ? 1 : 0,
      duration: const Duration(milliseconds: 500),
      child: AnimatedSlide(
        offset: _showIcon ? Offset.zero : const Offset(0, 0.12),
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOut,
        child: ScaleTransition(
          scale: Tween<double>(begin: 1.0, end: 1.07).animate(
            CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: outer,
                height: outer,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.13),
                  shape: BoxShape.circle,
                ),
              ),
              Container(
                width: inner,
                height: inner,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.20),
                  shape: BoxShape.circle,
                ),
              ),
              if (widget.data.image != null)
                Image.asset(
                  widget.data.image!,
                  width: 188,
                  height: 188,
                  fit: BoxFit.contain,
                )
              else
                Icon(widget.data.icon, size: compact ? 56 : 58, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButton() {
    return AnimatedOpacity(
      opacity: _showButton ? 1 : 0,
      duration: const Duration(milliseconds: 500),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: GestureDetector(
          onTapDown: (_) => setState(() => _isButtonPressed = true),
          onTapUp: (_) => setState(() => _isButtonPressed = false),
          onTapCancel: () => setState(() => _isButtonPressed = false),
          onTap: widget.onNext,
          child: Semantics(
            identifier: widget.data.ctaLabel != null
                ? 'onboarding.safety.acknowledge'
                : 'onboarding.next',
            button: true,
            child: AnimatedScale(
              scale: _isButtonPressed ? 0.95 : 1.0,
              duration: const Duration(milliseconds: 150),
              child: Container(
                width: double.infinity,
                height: 56,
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        widget.data.ctaLabel ?? widget.l10n.next,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFF1B9A43),
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ),
                    if (widget.data.ctaLabel == null) ...[
                      const SizedBox(width: 6),
                      const Icon(
                        CupertinoIcons.chevron_right,
                        color: Color(0xFF1B9A43),
                        size: 18,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.pageCount, (i) {
        final isActive = widget.pageIndex == i;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 26 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.white.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

// MARK: - Model

class _OnboardingPageData {
  final IconData icon;
  final String? image;
  final String title;
  final String description;
  final List<String> bullets;
  final String? ctaLabel;

  _OnboardingPageData({
    required this.icon,
    this.image,
    required this.title,
    required this.description,
    this.bullets = const [],
    this.ctaLabel,
  });
}
