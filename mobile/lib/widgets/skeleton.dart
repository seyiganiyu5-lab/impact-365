import 'package:flutter/material.dart';

import '../core/theme.dart';

/// Skeleton loading: grey shapes in the layout of the content that is
/// coming, with a soft light sweeping across. Used everywhere instead of a
/// spinning circle.
///
/// Wrap a group of [SkeletonBox]es in one [Skeleton] so they shine together.
class Skeleton extends StatefulWidget {
  const Skeleton({super.key, required this.child, this.onDark = false});

  final Widget child;

  /// Lighter shapes for purple backgrounds.
  final bool onDark;

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // No sweep when the phone asks for less motion.
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (still) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = widget.onDark
        ? Colors.white.withValues(alpha: 0.10)
        : SkeletonBox.color;
    final shine = widget.onDark
        ? Colors.white.withValues(alpha: 0.22)
        : const Color(0xFFF8F6F1);
    return Semantics(
      label: MaterialLocalizations.of(context).refreshIndicatorSemanticLabel,
      child: ExcludeSemantics(
        child: _SkeletonColor(
          color: base,
          child: AnimatedBuilder(
            animation: _c,
            child: widget.child,
            builder: (context, child) => ShaderMask(
              blendMode: BlendMode.srcATop,
              shaderCallback: (rect) {
                final t = _c.value * 3 - 1; // -1 → 2: sweeps across
                return LinearGradient(
                  begin: Alignment(t - 1, -0.3),
                  end: Alignment(t + 1, 0.3),
                  colors: [base, shine, base],
                  stops: const [0.35, 0.5, 0.65],
                ).createShader(rect);
              },
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class _SkeletonColor extends InheritedWidget {
  const _SkeletonColor({required this.color, required super.child});

  final Color color;

  @override
  bool updateShouldNotify(_SkeletonColor old) => old.color != color;
}

/// One grey shape. Width null = as wide as allowed.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({
    super.key,
    this.width,
    required this.height,
    this.radius = 8,
  });

  /// A line of text: [height] is the text's cap height, not its line.
  const SkeletonBox.line({super.key, this.width, this.height = 12})
    : radius = 6;

  const SkeletonBox.circle({super.key, required double size})
    : width = size,
      height = size,
      radius = 999;

  static const color = Color(0xFFECE9E2);

  final double? width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final c =
        context.dependOnInheritedWidgetOfExactType<_SkeletonColor>()?.color ??
        color;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: c,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

/// A list of cards (icon or avatar, a title line and a shorter line):
/// the default while a page loads.
class SkeletonList extends StatelessWidget {
  const SkeletonList({
    super.key,
    this.count = 4,
    this.padding = const EdgeInsets.fromLTRB(20, 8, 20, 24),
    this.header = true,
    this.card = true,
  });

  final int count;
  final EdgeInsets padding;

  /// A heading line above the list.
  final bool header;

  /// Items in white cards (false: plain rows).
  final bool card;

  @override
  Widget build(BuildContext context) {
    return Skeleton(
      child: ListView(
        padding: padding,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          if (header) ...[
            const SkeletonBox.line(width: 140, height: 14),
            const SizedBox(height: 16),
          ],
          for (var i = 0; i < count; i++) ...[
            SkeletonCard(card: card, lines: i.isEven ? 2 : 3),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

/// One card: icon square, a title line and one or two text lines.
class SkeletonCard extends StatelessWidget {
  const SkeletonCard({super.key, this.lines = 2, this.card = true});

  final int lines;
  final bool card;

  @override
  Widget build(BuildContext context) {
    final content = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SkeletonBox(width: 40, height: 40, radius: 12),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              const FractionallySizedBox(
                widthFactor: 0.55,
                child: SkeletonBox.line(height: 13),
              ),
              for (var i = 1; i < lines; i++) ...[
                const SizedBox(height: 10),
                FractionallySizedBox(
                  widthFactor: i == lines - 1 ? 0.7 : 0.95,
                  child: const SkeletonBox.line(height: 10),
                ),
              ],
            ],
          ),
        ),
      ],
    );
    if (!card) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: content,
      );
    }
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: content,
    );
  }
}

/// Replaces a button's label while it works ("Envoi…"): a short shining
/// bar, so buttons never show a spinning circle either.
class ButtonBusy extends StatelessWidget {
  const ButtonBusy({super.key, this.onDark = true, this.width = 72});

  /// True on purple / gold buttons (white bar).
  final bool onDark;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: MaterialLocalizations.of(context).refreshIndicatorSemanticLabel,
      child: Skeleton(
        onDark: onDark,
        child: SkeletonBox(width: width, height: 8, radius: 4),
      ),
    );
  }
}

/// A main tab while it loads: title, a large card, then a list.
class TabSkeleton extends StatelessWidget {
  const TabSkeleton({super.key, this.hero = 140, this.items = 3});

  /// Height of the large card under the title (0 = none).
  final double hero;
  final int items;

  @override
  Widget build(BuildContext context) {
    return Skeleton(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SkeletonBox.line(width: 150, height: 22),
            const SizedBox(height: 32),
            if (hero > 0) ...[
              SkeletonBox(height: hero, radius: 20),
              const SizedBox(height: 12),
            ],
            for (var i = 0; i < items; i++) ...[
              SkeletonCard(lines: i.isEven ? 2 : 3),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}

/// A form while it loads: a photo, then labelled fields.
class FormSkeleton extends StatelessWidget {
  const FormSkeleton({super.key, this.fields = 3});

  final int fields;

  @override
  Widget build(BuildContext context) {
    return Skeleton(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 72, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(child: SkeletonBox.circle(size: 88)),
            const SizedBox(height: 16),
            const Center(child: SkeletonBox.line(width: 160, height: 16)),
            const SizedBox(height: 40),
            for (var i = 0; i < fields; i++) ...[
              const SkeletonBox.line(width: 90),
              const SizedBox(height: 10),
              const SkeletonBox(height: 52, radius: 14),
              const SizedBox(height: 20),
            ],
          ],
        ),
      ),
    );
  }
}
