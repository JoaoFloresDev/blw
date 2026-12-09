// Diário header (João 09/12/2026, b33): no "⋯"; the title, the premium status tag under it
// and, when the diary has entries, the PDF export centered on the title line.
// Decisions: reports/2026-12-09_b33/UX-DECISIONS.md §D.

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../main.dart';
import '../providers/premium_provider.dart';
import '../services/screen_view_observer.dart';
import 'paywall_view.dart';
import 'premium_status_tag.dart';

// MARK: - Diário header

/// Title on one line (scales down to ~28pt for "Diario Alimentario"), the premium
/// status tag under it, and the PDF button centered on the title line.
class DiaryHeader extends StatelessWidget {
  final bool showPdf;
  final VoidCallback onPdf;

  const DiaryHeader({super.key, required this.showPdf, required this.onPdf});

  static const double _titleLineHeight = 44;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isPremium = context.watch<PremiumProvider>().isPremium;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: _titleLineHeight,
                child: Align(
                  alignment: Alignment.centerLeft,
                  // One line: scales down a little for "Diario Alimentario" (es)
                  // instead of wrapping under the PDF button.
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      l10n.foodDiary,
                      maxLines: 1,
                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.4,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ),
              ),
              Transform.translate(
                offset: const Offset(0, -4),
                child: PremiumStatusTag(
                  isPremium: isPremium,
                  onTap: () => isPremium
                      ? showPaywall(
                          context,
                          source: ScreenNames.diary,
                          mode: PaywallMode.owned,
                        )
                      : showPaywall(context, source: 'diary_tag'),
                ),
              ),
            ],
          ),
        ),
        if (showPdf) ...[
          const SizedBox(width: 12),
          SizedBox(
            height: _titleLineHeight,
            child: Center(child: _PdfButton(locked: !isPremium, onTap: onPdf)),
          ),
        ],
      ],
    );
  }
}

/// Same white-card look as the header buttons on the Foods tab (btn_*.png).
class _PdfButton extends StatelessWidget {
  final bool locked;
  final VoidCallback onTap;

  const _PdfButton({required this.locked, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      identifier: 'diary.pdf',
      button: true,
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        minimumSize: const Size(44, 44),
        onPressed: onTap,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 44,
              height: 44,
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Image.asset(
                'assets/images/btn_pdf.png',
                fit: BoxFit.contain,
              ),
            ),
            if (locked)
              const Positioned(top: -6, right: -6, child: _LockDot()),
          ],
        ),
      ),
    );
  }
}

class _LockDot extends StatelessWidget {
  const _LockDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18,
      height: 18,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF9500), Color(0xFFFFB340)],
        ),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 1.5),
      ),
      child: const Icon(CupertinoIcons.lock_fill, size: 9, color: Colors.white),
    );
  }
}
