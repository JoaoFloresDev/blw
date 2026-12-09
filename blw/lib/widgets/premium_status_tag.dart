// Premium status pill under the Diário title (João 09/12/2026, b33): free users see
// "SEJA PREMIUM ›", which opens the paywall directly (no intermediate modal); subscribers see
// "PREMIUM ATIVO", which opens the "você é premium" page. One widget for both, so the two
// states keep the same size and slot. Decisions: reports/2026-12-09_b33/UX-DECISIONS.md §D.

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/app_localizations.dart';

class PremiumStatusTag extends StatelessWidget {
  // MARK: - Properties
  final bool isPremium;
  final VoidCallback onTap;

  const PremiumStatusTag({
    super.key,
    required this.isPremium,
    required this.onTap,
  });

  static const Color _tagText = Color(0xFF5A3B00);

  // MARK: - View
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final label = isPremium ? l10n.premiumActiveTag : l10n.get('premiumGetTag');
    final hint = isPremium ? l10n.premiumActiveTagHint : l10n.get('premiumGetTagHint');

    final pill = Container(
      height: 26,
      padding: const EdgeInsets.symmetric(horizontal: 10),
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
          Icon(
            isPremium ? CupertinoIcons.checkmark_seal_fill : Icons.workspace_premium_rounded,
            size: 13,
            color: _tagText,
          ),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.4,
                color: _tagText,
              ),
            ),
          ),
          if (!isPremium) ...[
            const SizedBox(width: 3),
            const Icon(CupertinoIcons.chevron_right, size: 10, color: _tagText),
          ],
        ],
      ),
    );

    return Semantics(
      identifier: isPremium ? 'premium.activeTag' : 'premium.getTag',
      label: hint,
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        // 44pt touch target around the 26pt pill.
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
          child: Align(alignment: Alignment.centerLeft, widthFactor: 1, child: pill),
        ),
      ),
    );
  }
}
