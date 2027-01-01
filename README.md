# PromptBox
Flutter Material 3 Android app: AI prompt library (FA/EN UI, English prompt content).

## Run (requires Flutter SDK + Android Studio)
```
flutter pub get
flutter run
flutter build apk --release
```
No Flutter/Android SDK was available in the build environment used to create this ZIP, so no APK is included. Build above on your machine to produce `build/app/outputs/flutter-apk/app-release.apk`.

## Structure
- `lib/main.dart` — app, first-launch language picker, tabs
- `lib/models/prompt.dart` — PromptItem (id,title,category,description,prompt,previewImage,tags,isPremium; NO createdAt), Category
- `lib/services/` — PromptRepository (bundled asset + remote HTTPS JSON cache), StorageService (SharedPreferences: language, favorites, unlocked, caches), RewardedAdService, ClipboardService
- `lib/ui/` — Home (search+category+favorites filter), Detail, Settings, local Admin
- `assets/prompts.json` — 20 sample prompts + 6 categories

## Remote updates
Set `kRemotePromptsUrl` in `lib/services/prompt_repository.dart` to your HTTPS `prompts.json` (same schema as assets/prompts.json), host it anywhere static (GitHub Pages, S3, your server). Settings → Check remote updates fetches & caches it.

## Ads (manual config required)
`DemoRewardedAdService` is a clearly labeled DEMO. Reward is granted only after the demo "watch to end" path, never on early close. To go live: integrate AdMob/a domestic SDK, create an account + ad unit ID, add its Gradle dependency & app-ads.txt, and set reward=true ONLY in `onUserEarnedReward` (see code comments). Closing the ad must never unlock.

## Admin panel — honest scope
In-app Admin is LOCAL-ONLY (device storage, no login) — it is NOT a secure online panel and edits won't sync to other users. For real publishing: host `prompts.json` on your HTTPS backend above and upload the new file there (admins edit a copy locally, then upload). A multi-user authenticated backend (Firebase/Supabase/your server) is a separate project requiring accounts/API keys from you.

## External accounts/APIs needed for production
1. Google Play / AdMob account for rewarded ads. 2. Any HTTPS host for prompts.json. 3. (Optional) Firebase/Supabase if you want a true online admin.
