# Bayou Sky for Android

The Google Play version of Bayou Sky. It opens https://acadiandigitalstudio.com/bayou-sky/ full screen, so updating the website updates the app too. A new upload to Google Play is only needed when something in this folder changes.

- **Build:** every push that changes this folder runs the "Bayou Sky Android" workflow on GitHub. Its `bayou-sky-android` download holds the unsigned app bundle (`.aab`).
- **New version:** raise `versionCode` by 1 in `app/build.gradle` before each Google Play upload.
- **Signing key:** never put it in this repository, which is public.
- **Full screen:** the website must list the app's signing key fingerprint in `/.well-known/assetlinks.json`. Google Play shows that fingerprint after the first upload. Without it the app still works, but shows an address bar.

Copyright (c) 2026 Joseph Williams. All rights reserved. The Android Browser Helper library and the Gradle wrapper belong to their owners and use the Apache License 2.0.
