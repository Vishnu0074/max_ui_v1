import 'package:flutter/material.dart';

/// Horizontally scrolls [child] when its text is wider than [widthInCharacters].
class CharacterBasedMarquee extends StatefulWidget {
  final int widthInCharacters;
  final Widget child;
  final Duration? duration;
  final Duration minDuration;
  final Duration maxDuration;
  final int msPerCharacter;
  final double gap;
  final double widthFactor;
  final Curve curve;
  final Alignment alignment;

  const CharacterBasedMarquee({
    super.key,
    required this.widthInCharacters,
    required this.child,
    this.duration,
    this.minDuration = const Duration(milliseconds: 2000),
    this.maxDuration = const Duration(milliseconds: 8000),
    this.msPerCharacter = 120,
    this.gap = 24,
    this.widthFactor = 0.6,
    this.curve = Curves.linear,
    this.alignment = Alignment.centerLeft,
  });

  @override
  State<CharacterBasedMarquee> createState() => _CharacterBasedMarqueeState();
}

class _CharacterBasedMarqueeState extends State<CharacterBasedMarquee>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  bool _shouldScroll = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _evaluateScroll();
  }

  @override
  void didUpdateWidget(CharacterBasedMarquee oldWidget) {
    super.didUpdateWidget(oldWidget);
    _evaluateScroll();
  }

  void _evaluateScroll() {
    final text = _extractText(widget.child);
    final shouldScroll =
        text != null && text.length > widget.widthInCharacters;

    if (shouldScroll == _shouldScroll) return;

    _controller?.dispose();
    _controller = null;
    _shouldScroll = shouldScroll;

    if (_shouldScroll) {
      final computed = widget.duration ??
          Duration(
            milliseconds: (text!.length * widget.msPerCharacter).clamp(
              widget.minDuration.inMilliseconds,
              widget.maxDuration.inMilliseconds,
            ),
          );
      _controller = AnimationController(vsync: this, duration: computed)
        ..repeat();
    }

    if (mounted) setState(() {});
  }

  String? _extractText(Widget widget) {
    if (widget is Text) return widget.data ?? widget.textSpan?.toPlainText();
    if (widget is DefaultTextStyle) {
      return _extractText(widget.child);
    }
    return null;
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_shouldScroll || _controller == null) {
      return widget.child;
    }

    final text = _extractText(widget.child) ?? '';
    final style = widget.child is Text
        ? (widget.child as Text).style
        : DefaultTextStyle.of(context).style;
    final fontSize = style?.fontSize ?? 12.0;
    final maxWidth = fontSize * widget.widthInCharacters * widget.widthFactor;

    return SizedBox(
      width: maxWidth,
      child: ClipRect(
        child: AnimatedBuilder(
          animation: CurvedAnimation(parent: _controller!, curve: widget.curve),
          builder: (context, _) {
            final offset = _controller!.value * maxWidth;
            return Transform.translate(
              offset: Offset(-offset, 0),
              child: Row(
                children: [
                  Text(text, style: style),
                  SizedBox(width: widget.gap),
                  Text(text, style: style),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
