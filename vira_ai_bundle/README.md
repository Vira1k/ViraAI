# VIRA AI — consolidated 36-module prototype (2026-12-16)

**Important:** This is a newly authored prototype, **not** a tested 36-feature production application. All 36 feature names are present. Six local data modules are implemented as basic create/list/delete; eight AI modes share a working-in-principle Ollama chat client; dashboard and language/zero-paid concepts are UI/prototype-level. The rest are clearly labeled PLANNED. Voice Authentication is NOT implemented; no biometric security claim is made.

## Use in existing Flutter project (recommended)
1. Back up `C:\Users\vks37\Downloads\ViraAI\vira_ai`.
2. In the existing `vira_ai_flutter` project, merge `flutter_app/lib/main.dart` and dependencies from `flutter_app/pubspec.yaml`. Do not overwrite your entire pubspec or Serverpod-generated code.
3. Run `flutter pub add http shared_preferences` then `flutter pub get`.
4. Run `flutter run -d windows` (if Windows desktop enabled) or `flutter run` for Android.
5. Run Ollama locally: `ollama serve` (unless already running); ensure the model exists, e.g. `ollama pull qwen2.5:3b`.
6. Open Settings in the app. For Windows desktop set `http://localhost:11434`; for Android emulator use `http://10.0.2.2:11434`; for a real phone use your PC LAN IP and configure Ollama binding/firewall carefully.

## For a fresh Flutter scaffold
`flutter create vira_ai_flutter` then copy `flutter_app/lib/main.dart` into its `lib/` folder and run `flutter pub add http shared_preferences`.

## Platform notes
- HTTP cleartext may be blocked on Android. For local development set `android:usesCleartextTraffic="true"` on the `<application>` element in `android/app/src/main/AndroidManifest.xml`; do not use insecure HTTP for production.
- The Ollama HTTP call requires network access and Ollama to be running. A Flutter mobile build needs INTERNET permission in AndroidManifest.xml.
- This prototype does not use Serverpod for persistence. Local data is not encrypted, synced or authenticated.
- `flutter analyze`, compilation and device tests have NOT been run in this environment.
- See `docs/features.json` for the complete 36-module inventory.

## Submission honesty
Describe this as a 36-module **roadmap and prototype** with working local tools and Ollama integration pending verification, not as 36 completed features.
