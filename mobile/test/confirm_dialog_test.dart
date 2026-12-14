import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impact365/widgets/confirm_dialog.dart';

import 'notifications_test.dart' as nt;

/// The delete-account version: message, typed word, error, busy state.
Widget deleteDialog({VoidCallback? onConfirm, bool busy = false}) =>
    ConfirmDialog(
      icon: Icons.delete_outline_rounded,
      title: 'Supprimer mon compte',
      message:
          'Ton profil, ton journal, tes prières et tes demandes seront '
          'effacés définitivement.',
      confirmLabel: 'Supprimer définitivement',
      cancelLabel: 'Annuler',
      onConfirm: onConfirm,
      onCancel: () {},
      busy: busy,
      error: 'Une erreur est survenue. Réessaie.',
      child: const TextField(),
    );

void main() {
  setUpAll(() async {
    final sans = FontLoader('SourceSans3');
    for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
      sans.addFont(rootBundle.load('assets/fonts/SourceSans3-$w.ttf'));
    }
    await sans.load();
  });

  testWidgets('action on top, cancel below, both full width', (t) async {
    var confirmed = 0;
    await t.pumpWidget(
      nt.app('fr', Scaffold(body: deleteDialog(onConfirm: () => confirmed++))),
    );
    final action = t.getRect(find.byType(FilledButton));
    final cancel = t.getRect(find.byType(TextButton));
    expect(action.top, lessThan(cancel.top));
    expect(action.width, cancel.width);
    await t.tap(find.text('Supprimer définitivement'));
    expect(confirmed, 1);
  });

  testWidgets('no action until allowed, and none while busy', (t) async {
    await t.pumpWidget(nt.app('fr', Scaffold(body: deleteDialog())));
    expect(t.widget<FilledButton>(find.byType(FilledButton)).onPressed, isNull);
    await t.pumpWidget(
      nt.app('fr', Scaffold(body: deleteDialog(onConfirm: () {}, busy: true))),
    );
    expect(t.widget<FilledButton>(find.byType(FilledButton)).onPressed, isNull);
    expect(t.widget<TextButton>(find.byType(TextButton)).onPressed, isNull);
  });

  testWidgets('fits a small phone with large text', (t) async {
    t.view.physicalSize = const Size(320, 568) * 3;
    t.view.devicePixelRatio = 3;
    t.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(t.view.reset);
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    await t.pumpWidget(
      nt.app('fr', Scaffold(body: deleteDialog(onConfirm: () {}))),
    );
    expect(t.takeException(), isNull);
  });
}
