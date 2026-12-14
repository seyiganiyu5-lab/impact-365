import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impact365/core/transitions.dart';

/// quickSlide for an animation in a given state.
Widget build(AnimationStatus status, double value) {
  final c = AnimationController(
    vsync: const TestVSync(),
    value: value,
    duration: pageInDuration,
  );
  if (status == AnimationStatus.reverse) c.reverse(from: value);
  if (status == AnimationStatus.forward) c.forward(from: value);
  return Builder(
    builder: (context) => quickSlide(
      context,
      c,
      const AlwaysStoppedAnimation(0.5),
      const SizedBox(),
    ),
  );
}

void main() {
  testWidgets('opening slides in from the right', (t) async {
    await t.pumpWidget(build(AnimationStatus.forward, 0.3));
    expect(find.byType(SlideTransition), findsOneWidget);
    await t.pumpAndSettle();
  });

  testWidgets('going back only fades, and the page behind does not move', (
    t,
  ) async {
    await t.pumpWidget(build(AnimationStatus.reverse, 0.7));
    expect(find.byType(SlideTransition), findsNothing);
    expect(find.byType(FadeTransition), findsOneWidget);
    await t.pumpAndSettle();
  });
}
