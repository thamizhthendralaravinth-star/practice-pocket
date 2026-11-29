# Practice Pocket

A private practice and money organiser for two doctors, as one installable web app.

- `web/` is the app that GitHub Pages hosts. `index.html` is the phone layout, and `desk.html` is the laptop layout.
- `src/app.html` is the single source. Run `sh build.sh` to rebuild `web/`.
- `android/` wraps the phone app as an APK. The "Build Android APK" action produces it.

No personal data lives in this repository. Everything a user enters is encrypted on their own device with a key made from their pattern lock.
