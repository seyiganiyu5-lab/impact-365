import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'core/auth_links.dart';
import 'core/env.dart';
import 'core/locale_controller.dart';
import 'core/push.dart';
import 'core/router.dart';
import 'core/secure_session_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocaleController.init();
  await AuthFlow.load();

  if (!Env.isConfigured) {
    runApp(const _MissingConfigApp());
    return;
  }

  await Supabase.initialize(
    url: Env.supabaseUrl,
    publishableKey: Env.supabasePublishableKey,
    authOptions: FlutterAuthClientOptions(
      localStorage: SecureSessionStorage(supabaseUrl: Env.supabaseUrl),
    ),
  );

  // Phone alerts: needs Firebase settings in env.json (Android only).
  await Push.init();
  Push.openRoute = (route) => appRouter.push(route);

  runApp(const ImpactApp());
}

/// Shown when the app is launched without `--dart-define-from-file=env.json`.
class _MissingConfigApp extends StatelessWidget {
  const _MissingConfigApp();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Supabase is not configured.\n\n'
              'Copy env.example.json to env.json, fill in your project URL '
              'and publishable key, then run:\n\n'
              'flutter run --dart-define-from-file=env.json',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
