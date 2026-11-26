/// Supabase credentials are passed at build time so they never live in git:
///
///   flutter run --dart-define-from-file=env.json
///
/// See `env.example.json` at the root of the mobile project.
class Env {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );

  /// Google sign-in inside the app (Android account picker / iOS sheet)
  /// instead of a web page. The **Web** client ID from Google Cloud (the
  /// one also pasted in Supabase). Not secret. Empty = web page instead.
  static const googleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
  );

  /// The **iOS** client ID from Google Cloud (iPhone only).
  static const googleIosClientId = String.fromEnvironment(
    'GOOGLE_IOS_CLIENT_ID',
  );

  /// Shows the "Apple" sign-in button. Turn it on in env.json once Sign in
  /// with Apple is set up in Supabase (needs an Apple Developer account).
  static const appleSignIn = bool.fromEnvironment('ENABLE_APPLE_SIGN_IN');

  /// Firebase, for phone alerts (push notifications). From the Firebase
  /// console → Project settings → Your apps → the Android app. Not secret
  /// (they only identify the project). Empty = no phone alerts.
  static const firebaseApiKey = String.fromEnvironment('FIREBASE_API_KEY');
  static const firebaseAppId = String.fromEnvironment('FIREBASE_APP_ID');
  static const firebaseSenderId = String.fromEnvironment('FIREBASE_SENDER_ID');
  static const firebaseProjectId = String.fromEnvironment(
    'FIREBASE_PROJECT_ID',
  );

  static bool get pushConfigured =>
      firebaseApiKey.isNotEmpty &&
      firebaseAppId.isNotEmpty &&
      firebaseSenderId.isNotEmpty &&
      firebaseProjectId.isNotEmpty;

  static bool get isConfigured =>
      supabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty;
}
