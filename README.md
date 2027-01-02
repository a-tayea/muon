# Muon

Calm, distraction-minimal Flutter chat app with per-circle reachability, sender-side Don't Disturb, and an opt-in AI assistant that sends only the text you ask it to use.

Screen layout follows the pictures in the sibling plan repo, `docs/plan/design/`. Implementing agents should read `docs/plan/design/spec/README.md` there before writing UI code. If a picture and older text disagree on appearance, the picture wins.

## Getting Started

```bash
flutter pub get
flutter run --dart-define-from-file=settings.json
```

## Local settings

Copy `settings.example.json` to `settings.json` and fill in the empty values. `settings.json` is gitignored. Never commit real Supabase keys, Google client secrets, `google-services.json`, or keystore files.

The app reads those values with:

```bash
flutter run --dart-define-from-file=settings.json
```

| Key | What to put there |
|---|---|
| `supabaseUrl` | Hosted project URL |
| `supabaseAnonKey` | Hosted project's public anon key |
| `googleWebClientId` | Google Cloud web client ID. Android uses this as the server client ID |
| `googleAndroidClientId` | Google Cloud Android client ID. Register package `com.ahmed.muon` and the signing SHA-1 in Google Cloud; Dart does not send this ID |
| `googleServicesPath` | Local path to `google-services.json`, if you keep one |
| `serviceAccountKeyPath` | Local path to the Firebase service account file |

The Google client secret stays in the Supabase dashboard. It does not go in the app or in `settings.json`.

On Android, a wrong SHA-1, package name, or web client ID can make the account picker look as if it was cancelled. The Google plugin cannot tell that case apart from a real dismiss. If sign-in returns quietly with no picker result, check those three values.

## Email codes

Email sign-in needs these settings in the hosted Supabase project, under Authentication:

| Setting | Value |
|---|---|
| Your own email (SMTP) provider | Connected. The built-in sender reaches the project's team only |
| Email provider | Enabled, with new sign-ups allowed |
| Email OTP length | 6 |
| Minimum interval between emails | 60 seconds, the wait the app shows |
| "Confirm signup" and "Magic Link" email templates | The text of `supabase/templates/sign_in_code.html`. It shows `{{ .Token }}` and has no link |

Local Supabase takes the same template from `supabase/config.jsonc` and catches the emails at `http://127.0.0.1:54324`.

## Photos

Before release, the hosted Supabase project needs this, under Storage:

| Setting | Value |
|---|---|
| S3 protocol connection | Off. With it on, bulk delete tells a signed-in user whether a photo they may no longer see is still there, for example after being blocked |

Check too that the migration could create the `objects_refuse_single_delete` trigger on `storage.objects`.
