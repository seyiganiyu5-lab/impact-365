import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:impact365/core/push.dart';
import 'package:impact365/core/theme.dart';
import 'package:impact365/core/yoruba_fallback.dart';
import 'package:impact365/data/models.dart';
import 'package:impact365/features/profile/notifications_screen.dart';
import 'package:impact365/l10n/generated/app_localizations.dart';
import 'package:impact365/widgets/skeleton.dart';

Widget app(String lang, Widget home) => MaterialApp(
  theme: buildTheme(),
  locale: Locale(lang),
  supportedLocales: const [Locale('fr'), Locale('en'), Locale('yo')],
  localizationsDelegates: const [
    AppLocalizations.delegate,
    YoMaterialLocalizationsDelegate(),
    YoCupertinoLocalizationsDelegate(),
    YoWidgetsLocalizationsDelegate(),
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  home: home,
);

/// The page as members see it, with every alert switched on except SOS.
NotificationsView view({
  PhoneAlerts phone = PhoneAlerts.allowed,
  NotifyPrefs? prefs,
  bool loading = false,
  bool failed = false,
  void Function(NotifyTopic, bool)? onToggle,
  VoidCallback? onAllow,
}) => NotificationsView(
  prefs: loading
      ? null
      : prefs ?? const NotifyPrefs().copyWith(NotifyTopic.sos, false),
  phone: phone,
  failed: failed,
  onToggle: onToggle ?? (_, _) {},
  onAllow: onAllow ?? () {},
  onRetry: () {},
);

void main() {
  setUpAll(() async {
    final inter = FontLoader('SourceSans3');
    for (final w in ['Regular', 'Italic', 'Medium', 'SemiBold', 'Bold']) {
      inter.addFont(rootBundle.load('assets/fonts/SourceSans3-$w.ttf'));
    }
    await inter.load();
  });

  group('preferences', () {
    test('everything is on unless the member switched it off', () {
      final p = NotifyPrefs.fromJson({
        'notify_devotions': true,
        'notify_messages': false,
      });
      expect(p[NotifyTopic.devotions], isTrue);
      expect(p[NotifyTopic.messages], isFalse);
      expect(p[NotifyTopic.announcements], isTrue);
      expect(p[NotifyTopic.sos], isTrue);
      expect(p.copyWith(NotifyTopic.sos, false)[NotifyTopic.sos], isFalse);
      expect(Profile.fromJson({'id': 'x'}).notify[NotifyTopic.sos], isTrue);
    });
  });

  group('alert links', () {
    test('app pages and admin website only', () {
      expect(Push.linkOf({'route': '/inbox/abc'}), '/inbox/abc');
      expect(Push.linkOf({'route': '/devotion/1'}), '/devotion/1');
      expect(
        Push.linkOf({'url': 'https://admin.impact365jours.com/sos'}),
        'https://admin.impact365jours.com/sos',
      );
      expect(Push.linkOf({'route': '//evil.example'}), isNull);
      expect(Push.linkOf({'route': 'inbox'}), isNull);
      expect(Push.linkOf({'url': 'http://insecure.example'}), isNull);
      expect(Push.linkOf({'url': 'javascript:alert(1)'}), isNull);
      expect(Push.linkOf({}), isNull);
    });
  });

  group('Notifications page', () {
    testWidgets('four switches showing the member\'s choices', (t) async {
      await t.pumpWidget(app('fr', view()));
      expect(find.text('Notifications'), findsOneWidget);
      expect(find.text('5 minutes avec Dieu'), findsOneWidget);
      expect(find.text("Annonces de l'église"), findsOneWidget);
      expect(find.text('Messages'), findsOneWidget);
      expect(find.text('Holy SOS'), findsOneWidget);
      final switches = t.widgetList<Switch>(find.byType(Switch)).toList();
      expect(switches.map((s) => s.value), [true, true, true, false]);
      expect(find.text('Autoriser'), findsNothing);
    });

    testWidgets('tapping a row or its switch changes that alert', (t) async {
      final changes = <(NotifyTopic, bool)>[];
      await t.pumpWidget(
        app('en', view(onToggle: (topic, on) => changes.add((topic, on)))),
      );
      await t.tap(find.text('Holy SOS'));
      await t.tap(find.byType(Switch).first);
      expect(changes, [
        (NotifyTopic.sos, true),
        (NotifyTopic.devotions, false),
      ]);
    });

    testWidgets('blocked phone: explains and offers to allow', (t) async {
      var asked = 0;
      await t.pumpWidget(
        app('fr', view(phone: PhoneAlerts.blocked, onAllow: () => asked++)),
      );
      expect(find.text('Les alertes sont bloquées'), findsOneWidget);
      await t.tap(find.text('Autoriser'));
      expect(asked, 1);
    });

    testWidgets('app without alerts set up says so', (t) async {
      await t.pumpWidget(app('en', view(phone: PhoneAlerts.unavailable)));
      expect(
        find.textContaining('not available yet in this version'),
        findsOneWidget,
      );
      expect(find.byType(Switch), findsNWidgets(4));
    });

    testWidgets('loading shows skeletons, error offers retry', (t) async {
      await t.pumpWidget(app('fr', view(loading: true)));
      expect(find.byType(Switch), findsNothing);
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.byType(Skeleton), findsNWidgets(4));
      await t.pumpWidget(app('fr', view(failed: true)));
      expect(find.text('Réessayer'), findsOneWidget);
    });

    testWidgets('privacy note is always shown', (t) async {
      await t.pumpWidget(app('yo', view()));
      expect(find.textContaining('Fún àṣírí'), findsOneWidget);
    });
  });
}
