# iOS Flavors

Repo nay da co san:

- Shared schemes: `dev`, `staging`, `prod`
- Build configurations: `Debug-*`, `Release-*`, `Profile-*`
- `xcconfig` theo moi truong trong `ios/Flutter/`
- `Info.plist` doc `$(APP_DISPLAY_NAME)` va `$(PRODUCT_BUNDLE_IDENTIFIER)`

## Bundle Identifier Mac Dinh

- `dev` -> `com.example.flutterBase.dev`
- `staging` -> `com.example.flutterBase.staging`
- `prod` -> `com.example.flutterBase`

## Display Name Mac Dinh

- `Flutter Base Dev`
- `Flutter Base Staging`
- `Flutter Base`

## Chay App

- `flutter run --flavor dev -t lib/main_dev.dart`
- `flutter run --flavor staging -t lib/main_staging.dart`
- `flutter run --flavor prod -t lib/main_prod.dart`

Khi can URL rieng tung moi truong:

- `flutter run --flavor dev -t lib/main_dev.dart --dart-define=APP_NAME=MyApp Dev --dart-define=API_BASE_URL=https://dev.example.com`

## Neu Muon Doi Ten Hoac Bundle ID

- Sua cac file `ios/Flutter/*-dev.xcconfig`
- Sua cac file `ios/Flutter/*-staging.xcconfig`
- Sua cac file `ios/Flutter/*-prod.xcconfig`

## Luu Y

- Mo `ios/Runner.xcworkspace` neu can xac nhan schemes trong Xcode.
- Khong commit secret vao source code hoac `xcconfig`.
- Gia tri production nen di qua CI/CD secrets hoac local secure config.
