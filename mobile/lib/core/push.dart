import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/generated/app_localizations.dart';
import 'env.dart';
import 'locale_controller.dart';
import 'theme.dart';

/// Phone alerts (push notifications) through Firebase Cloud Messaging.
///
/// The phone's Firebase token is saved in Supabase (push_devices) while a
/// member is signed in; the server decides who gets which alert. Tapping an
/// alert opens the matching page (chat, devotion, Holy SOS...).
///
/// Android only for now: iPhone alerts need an Apple Developer account.
class Push {
  Push._();

  // Uses the classic FCM registration token (getToken / onTokenRefresh),
  // which the `push` server function sends to. firebase_messaging 17 marks
  // it deprecated in favour of a newer "installation ID" flow; it still
  // works, and switching would need the server changed at the same time.

  /// Shows alerts that arrive while the app is open.
  static final messengerKey = GlobalKey<ScaffoldMessengerState>();

  static bool _ready = false;
  static String? _token;

  /// A page to open once the app has started (alert tapped while closed).
  static String? _pending;

  /// Opens an app page; set by the router.
  static void Function(String route)? openRoute;

  static const _askedKey = 'push_permission_asked';

  /// True when Firebase is set up in env.json and started on this phone.
  static bool get available => _ready;

  /// Why alerts are off on this phone (shown on the Notifications page to
  /// help with setup). Never contains the values themselves.
  static String? problem;

  static Future<void> init() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      problem = 'Android only for now';
      return;
    }
    if (!Env.pushConfigured) {
      final missing = [
        if (Env.firebaseApiKey.isEmpty) 'FIREBASE_API_KEY',
        if (Env.firebaseAppId.isEmpty) 'FIREBASE_APP_ID',
        if (Env.firebaseSenderId.isEmpty) 'FIREBASE_SENDER_ID',
        if (Env.firebaseProjectId.isEmpty) 'FIREBASE_PROJECT_ID',
      ];
      problem = 'env.json: missing ${missing.join(', ')}';
      return;
    }
    try {
      await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: Env.firebaseApiKey,
          appId: Env.firebaseAppId,
          messagingSenderId: Env.firebaseSenderId,
          projectId: Env.firebaseProjectId,
        ),
      );
      _ready = true;
    } catch (e) {
      debugPrint('Push disabled, Firebase did not start: $e');
      problem = 'Firebase did not start: $e';
      return;
    }

    final m = FirebaseMessaging.instance;
    // ignore: deprecated_member_use
    m.onTokenRefresh.listen((t) {
      _token = t;
      unawaited(_register());
    });
    FirebaseMessaging.onMessage.listen(_showInApp);
    FirebaseMessaging.onMessageOpenedApp.listen((msg) => open(msg.data));
    final first = await m.getInitialMessage().catchError((_) => null);
    if (first != null) _pending = linkOf(first.data);

    Supabase.instance.client.auth.onAuthStateChange.listen((s) {
      if (s.session != null &&
          (s.event == AuthChangeEvent.signedIn ||
              s.event == AuthChangeEvent.initialSession)) {
        unawaited(sync());
      }
    });
    LocaleController.instance.addListener(() => unawaited(sync()));
  }

  /// Whether this phone lets the app show alerts.
  static Future<bool> allowed() async {
    if (!_ready) return false;
    final s = await FirebaseMessaging.instance.getNotificationSettings();
    return s.authorizationStatus == AuthorizationStatus.authorized ||
        s.authorizationStatus == AuthorizationStatus.provisional;
  }

  /// Asks the phone for permission (Android 13+ shows a dialog), then saves
  /// the token. Returns whether alerts are allowed.
  static Future<bool> askPermission() async {
    if (!_ready) return false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_askedKey, true);
    final s = await FirebaseMessaging.instance.requestPermission();
    final ok =
        s.authorizationStatus == AuthorizationStatus.authorized ||
        s.authorizationStatus == AuthorizationStatus.provisional;
    if (ok) await sync();
    return ok;
  }

  /// Asks once, the first time the member reaches the home page.
  static Future<void> askOnce() async {
    if (!_ready) return;
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_askedKey) ?? false) return;
    await askPermission();
  }

  /// Saves this phone's token (and language) for the signed-in member.
  static Future<void> sync() async {
    if (!_ready || Supabase.instance.client.auth.currentSession == null) {
      return;
    }
    try {
      if (!await allowed()) return;
      // ignore: deprecated_member_use
      _token ??= await FirebaseMessaging.instance.getToken();
      await _register();
    } catch (e) {
      debugPrint('Push sync failed: $e');
    }
  }

  static Future<void> _register() async {
    final token = _token;
    if (token == null || Supabase.instance.client.auth.currentSession == null) {
      return;
    }
    await Supabase.instance.client.rpc(
      'register_push_device',
      params: {
        'p_token': token,
        'p_platform': 'android',
        'p_lang': LocaleController.instance.languageCode,
      },
    );
  }

  /// Call before signing out: this phone stops receiving the member's alerts.
  static Future<void> unregister() async {
    if (!_ready) return;
    try {
      // ignore: deprecated_member_use
      final token = _token ?? await FirebaseMessaging.instance.getToken();
      if (token == null) return;
      await Supabase.instance.client
          .rpc('unregister_push_device', params: {'p_token': token})
          .timeout(const Duration(seconds: 5));
    } catch (e) {
      debugPrint('Push unregister failed: $e');
    }
  }

  /// The page or web address an alert points to.
  @visibleForTesting
  static String? linkOf(Map<String, dynamic> data) {
    final route = data['route'];
    if (route is String && route.startsWith('/') && !route.startsWith('//')) {
      return route;
    }
    final url = data['url'];
    if (url is String && url.startsWith('https://')) return url;
    return null;
  }

  /// Opens what an alert points to.
  static void open(Map<String, dynamic> data) {
    final link = linkOf(data);
    if (link == null) return;
    if (link.startsWith('https://')) {
      unawaited(
        launchUrl(Uri.parse(link), mode: LaunchMode.externalApplication),
      );
    } else {
      openRoute?.call(link);
    }
  }

  /// The page from an alert tapped while the app was closed, once.
  static String? takePending() {
    final p = _pending;
    _pending = null;
    return p;
  }

  static void _showInApp(RemoteMessage msg) {
    final n = msg.notification;
    final messenger = messengerKey.currentState;
    if (n == null || messenger == null) return;
    final l = AppLocalizations.of(messenger.context);
    final link = linkOf(msg.data);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.deepPurple,
          duration: const Duration(seconds: 6),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if ((n.title ?? '').isNotEmpty)
                Text(
                  n.title!,
                  style: AppText.labelLarge.copyWith(color: Colors.white),
                ),
              if ((n.body ?? '').isNotEmpty)
                Text(
                  n.body!,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.bodySmall.copyWith(color: Colors.white70),
                ),
            ],
          ),
          action: link == null
              ? null
              : SnackBarAction(
                  label: l.pushOpen,
                  textColor: AppColors.gold,
                  onPressed: () => open(msg.data),
                ),
        ),
      );
  }
}
