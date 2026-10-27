# Abdallah Mohsen | Flutter Developer Portfolio

A personal portfolio built entirely with Flutter Web: animated hero, interactive
background, skills bento grid, filterable project gallery with details dialog,
and a working contact form (EmailJS).

## Run locally

```bash
flutter pub get
flutter run -d chrome
```

## Add or edit a project

All projects live in `lib/utils/project_utils.dart`. Add a `ProjectUtils(...)`
entry with an image in `assets/images/projects/` (WebP, about 1280px wide), a
category, and at least one store link. The counters on the page update
automatically. `flutter test` checks that every image exists and every link is
well formed.

## Deploy (Vercel)

The repo is ready for Vercel: `vercel.json` + `scripts/vercel_install.sh`
install Flutter in the build container and publish `build/web`.

1. Sign in at https://vercel.com with GitHub.
2. **Add New → Project**, import this repository, keep the detected settings, press **Deploy**.
3. Every push to `main` redeploys automatically.
