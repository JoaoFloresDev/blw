// Suggestion flow sheet (João 09/12/2026 on b32, UX-DECISIONS.md §E). One bottom sheet with
// up to three steps:
//   S1 "1 de 2": "O que você gostaria de ver mais aqui?" — 3 options + "Outros", one tap
//      answers and slides to S2 (only in the 5th-open modal);
//   S2 "2 de 2": "O que você gostaria que entregássemos mais no app?" — free text, "Enviar"
//      and (after S1) "Pular";
//   Thanks: a green check that draws itself + "Obrigado!", always — a send never fails in
//      the UI (SuggestionOutbox retries in the background). Auto-closes after 1.8 s.
// Closable at any point (X or swipe down).

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'feature_poll.dart';

// MARK: - Strings

class SuggestionFlowStrings {
  const SuggestionFlowStrings({
    required this.step1,
    required this.step2,
    required this.pollTitle,
    required this.pollSubtitle,
    required this.other,
    required this.textTitle,
    required this.textSubtitle,
    required this.placeholder,
    required this.send,
    required this.skip,
    required this.close,
    required this.thanksTitle,
    required this.thanksBody,
  });

  final String step1;
  final String step2;
  final String pollTitle;
  final String pollSubtitle;
  final String other;
  final String textTitle;
  final String textSubtitle;
  final String placeholder;
  final String send;
  final String skip;
  final String close;
  final String thanksTitle;
  final String thanksBody;
}

enum _Step { poll, text, thanks }

/// Opens the flow. [withPoll] = the 5th-open modal (S1 → S2); false = the permanent row (S2).
Future<void> showSuggestionFlowSheet(
  BuildContext context, {
  required FeaturePollConfig config,
  required SuggestionFlowStrings strings,
  required String source,
  required bool withPoll,
  required Color background,
}) async {
  FeaturePollService.instance.onEvent?.call('feature_suggestion_opened', {'source': source});
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: background,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (_) => _SuggestionFlow(config: config, strings: strings, source: source, withPoll: withPoll),
  );
}

class _SuggestionFlow extends StatefulWidget {
  const _SuggestionFlow({
    required this.config,
    required this.strings,
    required this.source,
    required this.withPoll,
  });

  final FeaturePollConfig config;
  final SuggestionFlowStrings strings;
  final String source;
  final bool withPoll;

  @override
  State<_SuggestionFlow> createState() => _SuggestionFlowState();
}

class _SuggestionFlowState extends State<_SuggestionFlow> {
  // MARK: - State
  final TextEditingController _text = TextEditingController();
  late _Step _step = widget.withPoll ? _Step.poll : _Step.text;
  late final List<FeaturePollOption> _options =
      FeaturePollService.instance.orderedOptions(widget.config);
  Timer? _autoClose;

  FeaturePollStyle get _style => widget.config.style;
  SuggestionFlowStrings get _s => widget.strings;
  bool get _canSend => _text.text.trim().length >= kSuggestionMinLength;

  @override
  void dispose() {
    _autoClose?.cancel();
    _text.dispose();
    super.dispose();
  }

  // MARK: - Actions
  void _answer(String optionId, int position) {
    HapticFeedback.lightImpact();
    FeaturePollService.instance.answer(optionId, position, widget.config, source: widget.source);
    setState(() => _step = _Step.text);
  }

  void _send() {
    if (!_canSend) return;
    FeaturePollService.instance.submitText(_text.text, widget.config, source: widget.source);
    _showThanks();
  }

  void _showThanks() {
    FocusScope.of(context).unfocus();
    HapticFeedback.mediumImpact();
    setState(() => _step = _Step.thanks);
    _autoClose = Timer(const Duration(milliseconds: 1800), _close);
  }

  void _close() {
    if (mounted) Navigator.of(context).maybePop();
  }

  // MARK: - View
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            transitionBuilder: (child, animation) => SlideTransition(
              position: Tween<Offset>(begin: const Offset(0.25, 0), end: Offset.zero).animate(animation),
              child: FadeTransition(opacity: animation, child: child),
            ),
            layoutBuilder: (current, previous) => Stack(
              alignment: Alignment.topCenter,
              children: [...previous, if (current != null) current],
            ),
            child: KeyedSubtree(key: ValueKey(_step), child: _stepView()),
          ),
        ),
      ),
    );
  }

  Widget _stepView() {
    switch (_step) {
      case _Step.poll:
        return _pollView();
      case _Step.text:
        return _textView();
      case _Step.thanks:
        return _ThanksView(style: _style, title: _s.thanksTitle, body: _s.thanksBody, onTap: _close);
    }
  }

  Widget _header({String? caption, required String title, String? subtitle}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (caption != null) ...[
                    Text(caption,
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _style.textSecondary)),
                    const SizedBox(height: 4),
                  ],
                  Text(title,
                      style: TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold, height: 1.2, color: _style.textPrimary)),
                ],
              ),
            ),
            Semantics(
              button: true,
              label: _s.close,
              child: CupertinoButton(
                padding: EdgeInsets.zero,
                minimumSize: const Size(44, 44),
                onPressed: _close,
                child: Icon(CupertinoIcons.xmark, size: 17, color: _style.textSecondary),
              ),
            ),
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 6),
          Text(subtitle, style: TextStyle(fontSize: 15, height: 1.35, color: _style.textSecondary)),
        ],
      ],
    );
  }

  Widget _pollView() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _header(caption: _s.step1, title: _s.pollTitle, subtitle: _s.pollSubtitle),
        const SizedBox(height: 16),
        for (var i = 0; i < _options.length; i++) ...[
          _OptionRow(
            style: _style,
            title: _options[i].title,
            onTap: () => _answer(_options[i].id, i),
          ),
          const SizedBox(height: 10),
        ],
        _OptionRow(
          style: _style,
          title: _s.other,
          chevron: true,
          onTap: () => _answer(FeaturePollOption.otherId, _options.length),
        ),
      ],
    );
  }

  Widget _textView() {
    final afterPoll = widget.withPoll;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _header(caption: afterPoll ? _s.step2 : null, title: _s.textTitle, subtitle: _s.textSubtitle),
        const SizedBox(height: 14),
        CupertinoTextField(
          controller: _text,
          autofocus: true,
          minLines: 4,
          maxLines: 7,
          maxLength: kSuggestionMaxLength,
          placeholder: _s.placeholder,
          placeholderStyle: TextStyle(color: _style.textSecondary.withValues(alpha: 0.85), fontSize: 17),
          style: TextStyle(color: _style.textPrimary, fontSize: 17),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _style.cardBackground,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _style.outline),
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 14),
        CupertinoButton(
          color: _style.accent,
          disabledColor: _style.accent.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(14),
          onPressed: _canSend ? _send : null,
          child: Text(_s.send,
              style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600)),
        ),
        if (afterPoll)
          CupertinoButton(
            onPressed: _showThanks,
            child: Text(_s.skip, style: TextStyle(color: _style.textSecondary, fontSize: 16)),
          ),
      ],
    );
  }
}

// MARK: - Option row

class _OptionRow extends StatefulWidget {
  const _OptionRow({required this.style, required this.title, required this.onTap, this.chevron = false});

  final FeaturePollStyle style;
  final String title;
  final VoidCallback onTap;
  final bool chevron;

  @override
  State<_OptionRow> createState() => _OptionRowState();
}

class _OptionRowState extends State<_OptionRow> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final style = widget.style;
    return Semantics(
      button: true,
      label: widget.title,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _pressed ? 0.98 : 1,
          duration: const Duration(milliseconds: 120),
          child: Container(
            constraints: const BoxConstraints(minHeight: 52),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: _pressed ? style.accent.withValues(alpha: 0.08) : style.cardBackground,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 6, offset: const Offset(0, 2)),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(widget.title,
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: style.textPrimary)),
                ),
                if (widget.chevron) Icon(CupertinoIcons.chevron_right, size: 16, color: style.textSecondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// MARK: - Thanks

class _ThanksView extends StatefulWidget {
  const _ThanksView({required this.style, required this.title, required this.body, required this.onTap});

  final FeaturePollStyle style;
  final String title;
  final String body;
  final VoidCallback onTap;

  @override
  State<_ThanksView> createState() => _ThanksViewState();
}

class _ThanksViewState extends State<_ThanksView> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..forward();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final circle = CurvedAnimation(parent: _c, curve: const Interval(0, 0.45, curve: Curves.elasticOut));
    final check = CurvedAnimation(parent: _c, curve: const Interval(0.35, 0.75, curve: Curves.easeOut));
    final text = CurvedAnimation(parent: _c, curve: const Interval(0.5, 1, curve: Curves.easeOut));
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ScaleTransition(
              scale: circle,
              child: Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(color: widget.style.accent, shape: BoxShape.circle),
                child: AnimatedBuilder(
                  animation: check,
                  builder: (context, child) => CustomPaint(painter: _CheckPainter(check.value)),
                ),
              ),
            ),
            const SizedBox(height: 18),
            FadeTransition(
              opacity: text,
              child: Column(
                children: [
                  Text(widget.title,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: widget.style.textPrimary)),
                  const SizedBox(height: 8),
                  Text(widget.body,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, height: 1.35, color: widget.style.textSecondary)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// White checkmark drawn from 0 to [progress].
class _CheckPainter extends CustomPainter {
  _CheckPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final path = Path()
      ..moveTo(size.width * 0.28, size.height * 0.52)
      ..lineTo(size.width * 0.44, size.height * 0.67)
      ..lineTo(size.width * 0.73, size.height * 0.36);
    final metric = path.computeMetrics().first;
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(metric.extractPath(0, metric.length * progress), paint);
  }

  @override
  bool shouldRepaint(_CheckPainter old) => old.progress != progress;
}
