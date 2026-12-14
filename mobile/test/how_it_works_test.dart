import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impact365/core/locale_controller.dart';
import 'package:impact365/widgets/how_it_works.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_layout_test.dart' as hm;
import 'word_screen_test.dart' as wd;

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await LocaleController.init();
    final lato = FontLoader('Lato');
    for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
      lato.addFont(rootBundle.load('assets/fonts/Lato-$w.ttf'));
    }
    await lato.load();
  });

  testWidgets('Parole "i": how it works, 5 points', (t) async {
    await t.pumpWidget(wd.wordApp('fr', wd.sample()));
    await t.pump();
    await t.tap(find.byTooltip('À propos des dévotions'));
    await t.pump(const Duration(milliseconds: 400));
    expect(find.byType(HowItWorksCard), findsOneWidget);
    expect(find.text('Comment ça fonctionne'), findsOneWidget);
    for (final label in ['Matin', 'Midi', 'Soir', 'Automatique', 'Rappels']) {
      expect(
        find.textContaining('$label : ', findRichText: true),
        findsWidgets,
      );
    }
  });

  testWidgets('Home flame: the streak, then how it works', (t) async {
    await t.pumpWidget(hm.homeApp('fr', hm.sampleHome()));
    await t.pump();
    await t.tap(find.byTooltip('Ta série'));
    await t.pump(const Duration(milliseconds: 400));
    expect(find.byType(HowItWorksCard), findsOneWidget);
    expect(find.textContaining('Jour manqué : ', findRichText: true), findsOne);
  });

  for (final lang in ['fr', 'yo']) {
    testWidgets('fits a small phone with large text ($lang)', (t) async {
      t.view.physicalSize = const Size(320, 568) * 3;
      t.view.devicePixelRatio = 3;
      t.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(t.view.reset);
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      await t.pumpWidget(wd.wordApp(lang, wd.sample()));
      await t.pump();
      await t.tap(find.byIcon(Icons.info_outline_rounded));
      await t.pump(const Duration(milliseconds: 400));
      expect(t.takeException(), isNull);
    });
  }
}
