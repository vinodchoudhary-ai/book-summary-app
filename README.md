# Book Worm (working name)

Book summaries in simple words for Android and iPhone, built with Flutter.
One codebase builds both apps.

## What version 1 does

- Library with search, categories and "book of the day"
- Book page with key ideas, Read, Listen and Speed read
- Reader: one key idea per page, Full and Fast modes, takeaway and
  "Try this" cards, contents, text size, dark mode, auto-bookmark
- Read-aloud with the phone's own voice (prefers Indian English)
- Speed reader: 100 to 800 words per minute, focus letter, remembers position
- 3-question quiz; all correct marks the book finished
- My books: continue reading, saved, finished; daily reading streak
- Settings: privacy policy, terms, copyright and takedown, delete my data
- Works fully offline; no account, no ads, no tracking

Subscriptions are not built yet (to be decided).

## Adding a summary

1. Add `assets/books/<id>.json` (see `atomic-habits.json` for the format).
2. Add the book to `assets/books/index.json`.
3. Run `flutter test`. A test checks every summary follows the safe format:
   3,000 to 4,000 words, 6 to 12 key ideas, 3 quiz questions.

Content rules: our own words, ordered by idea (not chapter by chapter),
our own examples, at most two one-line quotes, no book covers.

## Running it

```
flutter pub get
flutter run            # on a connected phone or emulator
flutter test
flutter build apk      # Android
flutter build ios      # iPhone, needs a Mac with Xcode
```

GitHub Actions (`.github/workflows/build.yml`) runs the tests and builds an
Android APK on every push to `main`. Download it from the run's Artifacts
section. It also checks that the iPhone app compiles.

## Before store release

- Choose the final app name: change `AppInfo` in `lib/theme.dart`, the Android
  label in `android/app/src/main/AndroidManifest.xml` and the iOS display name
  in `ios/Runner/Info.plist`.
- The app id is `com.bookwormsummaries.app` (Android and iOS). It can never change after the first store upload, so confirm it before then.
- Replace the support email and website in `lib/theme.dart`.
- Replace the DRAFT legal text in `lib/legal.dart` after a lawyer review, and
  publish the same pages on the website.
- Set up Android release signing (upload key) and iOS signing.
- App icon and splash screen.
