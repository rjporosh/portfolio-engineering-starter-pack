# Android Setup

Requirements: Android Studio, JDK 17, Android SDK matching compileSdk 36.
This starter intentionally does not include a Gradle wrapper. Generate it with a
compatible locally installed Gradle and commit wrapper files.

```bash
gradle wrapper
./gradlew :app:assembleDebug
```

The scaffold has not been built in this environment. Verify plugin/dependency versions
against the installed Android Studio toolchain. Current minSdk is 29 (Android 10);
Android 7 is not supported by this baseline.
