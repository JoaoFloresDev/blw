import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../main.dart';

// MARK: - Card

/// Collapsible guidance card (Tips and Recipes screens).
class InfoCard extends StatelessWidget {
  final String id;
  final IconData icon;
  final Color iconColor;
  final String title;
  final List<Widget> children;
  final bool initiallyExpanded;

  const InfoCard({
    super.key,
    required this.id,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.children,
    this.initiallyExpanded = false,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      identifier: id,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            initiallyExpanded: initiallyExpanded,
            minTileHeight: 56,
            tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            title: Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
                letterSpacing: -0.4,
              ),
            ),
            iconColor: AppColors.textSecondary,
            collapsedIconColor: AppColors.textSecondary,
            children: children,
          ),
        ),
      ),
    );
  }
}

// MARK: - Content

/// Renders a guidance block stored as numbered l10n keys:
/// `<prefix>Intro`, `<prefix>Item1..n`, `<prefix>Sub1..nTitle` with
/// `<prefix>SubNItem1..n` and `<prefix>SubNDay1..n` (example day), and
/// `<prefix>Footer`. Missing parts are skipped.
class InfoBlockContent extends StatelessWidget {
  final String prefix;
  final Color accent;

  const InfoBlockContent({
    super.key,
    required this.prefix,
    this.accent = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final intro = l10n.find('${prefix}Intro');
    final items = l10n.getList('${prefix}Item');
    final footer = l10n.find('${prefix}Footer');

    final children = <Widget>[];
    void gap(double height) {
      if (children.isNotEmpty) children.add(SizedBox(height: height));
    }

    if (intro != null) children.add(_paragraph(intro));
    if (items.isNotEmpty) {
      gap(10);
      children.add(_bullets(items));
    }
    for (var i = 1;; i++) {
      final title = l10n.find('${prefix}Sub${i}Title');
      if (title == null) break;
      gap(14);
      children.add(_subheader(title));
      final subItems = l10n.getList('${prefix}Sub${i}Item');
      if (subItems.isNotEmpty) {
        children
          ..add(const SizedBox(height: 8))
          ..add(_bullets(subItems));
      }
      final day = l10n.getList('${prefix}Sub${i}Day');
      if (day.isNotEmpty) {
        children
          ..add(const SizedBox(height: 4))
          ..add(_exampleDay(l10n.get('infoExampleDay'), day));
      }
    }
    if (footer != null) {
      gap(8);
      children.add(_paragraph(footer, emphasized: true));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }

  Widget _exampleDay(String label, List<String> lines) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _subheader(label, color: accent),
          const SizedBox(height: 8),
          _bullets(lines, icon: CupertinoIcons.clock, iconColor: accent),
        ],
      ),
    );
  }

  Widget _subheader(String text, {Color? color}) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: color ?? AppColors.textPrimary,
        letterSpacing: -0.2,
        height: 1.3,
      ),
    );
  }

  Widget _paragraph(String text, {bool emphasized = false}) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 15,
        color: emphasized ? AppColors.textPrimary : AppColors.textSecondary,
        fontWeight: emphasized ? FontWeight.w500 : FontWeight.w400,
        height: 1.5,
        letterSpacing: -0.2,
      ),
    );
  }

  Widget _bullets(
    List<String> lines, {
    IconData? icon,
    Color iconColor = AppColors.textSecondary,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final line in lines)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (icon != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Icon(icon, size: 15, color: iconColor),
                  )
                else
                  const Padding(
                    padding: EdgeInsets.only(top: 1),
                    child: Text(
                      '•',
                      style: TextStyle(fontSize: 15, color: AppColors.textSecondary),
                    ),
                  ),
                const SizedBox(width: 8),
                Expanded(child: _paragraph(line)),
              ],
            ),
          ),
      ],
    );
  }
}
