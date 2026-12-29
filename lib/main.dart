name: Build School Connect APK

on:
  workflow_dispatch:
  push:
    branches: [ main, master ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Setup Flutter SDK
        uses: subosito/flutter-action@v2
        with:
          channel: 'stable'

      - name: Scaffold Flutter project
        run: |
          flutter create school_connect_app --project-name school_connect --org com.schoolconnect.app
          cp lib/main.dart school_connect_app/lib/main.dart

      - name: Build APK
        working-directory: school_connect_app
        run: |
          flutter pub get
          flutter build apk --release

      - name: Upload APK
        uses: actions/upload-artifact@v4
        with:
          name: School-Connect-APK
          path: school_connect_app/build/app/outputs/flutter-apk/app-release.apk
