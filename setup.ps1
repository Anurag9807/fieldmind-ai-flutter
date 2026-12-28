$ErrorActionPreference = "Stop"
function Check($s) { if ($LASTEXITCODE -ne 0) { throw "$s fail ho gaya" } }
function Edit($file, $old, $new) {
  $p = (Resolve-Path $file).Path
  [IO.File]::WriteAllText($p, ([IO.File]::ReadAllText($p) -replace $old, $new))
}

Edit "android\app\build.gradle.kts" 'applicationId = "[^"]+"' 'applicationId = "com.anurag9807.fieldmind"'
Edit "android\app\src\main\AndroidManifest.xml" 'android:label="[^"]*"' 'android:label="FieldMind AI"'
if (-not (Select-String -Path "android\app\src\main\AndroidManifest.xml" -Pattern "permission.INTERNET" -Quiet)) {
  Edit "android\app\src\main\AndroidManifest.xml" '<application' '<uses-permission android:name="android.permission.INTERNET"/><application'
}
if (-not (Select-String -Path "pubspec.yaml" -Pattern "assets/icon.png" -Quiet)) {
  Edit "pubspec.yaml" '(?m)^  uses-material-design: true' "  uses-material-design: true`n  assets:`n    - assets/icon.png"
}
[IO.File]::WriteAllText("$PWD\flutter_launcher_icons.yaml", "flutter_launcher_icons:`n  android: true`n  ios: true`n  remove_alpha_ios: true`n  image_path: assets/icon.png`n")

flutter pub add firebase_core firebase_ai firebase_app_check; Check "packages"
flutter pub add --dev flutter_launcher_icons; Check "icon package"
dart run flutter_launcher_icons; Check "app icon"

npm install -g firebase-tools; Check "firebase tools"
firebase login; Check "login"
dart pub global activate flutterfire_cli; Check "flutterfire"
dart pub global run flutterfire_cli:flutterfire configure --platforms=android; Check "firebase configure"

Add-Content .gitignore "`nlib/firebase_options.dart`nandroid/app/google-services.json"
flutter analyze --no-fatal-infos --no-fatal-warnings; Check "analyze"
flutter test; Check "test"
Write-Host "Setup ho gaya. Ab: flutter run" -ForegroundColor Green
