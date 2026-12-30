STEP UP ACADEMY - GitHub APK project files

Repository layout:
  .github/workflows/build.yml
  assets/index.html
  lib/main.dart
  pubspec.yaml

Copy these files/folders into the ROOT of your GitHub repository, preserving paths.
Then commit and open GitHub Actions. Run "Build STEP UP ACADEMY APK".
When the run succeeds, open the run, scroll to Artifacts, and download STEP-UP-ACADEMY-APK.

The HTML application is loaded locally inside Android WebView. Browser-only Google OAuth
in the supplied HTML is not enabled in the APK; local app data remains on the device.
Add the supplied STEP UP logo as a separate Android launcher icon in a later icon setup step.
