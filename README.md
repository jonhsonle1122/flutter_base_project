# Flutter Product Base

Starter template Flutter theo huong product-ready, toi uu cho kha nang mo rong va bao tri.

## Checklist Sau Clone

- Chay `flutter create .` de tao lai `android/`, `ios/`, `web/` va cac platform folder can thiet.
- Doi `name`, `description`, `version` trong `pubspec.yaml`.
- Find-replace package prefix `flutter_base` thanh ten project moi.
- Cap nhat `lib/core/config/app_config.dart` neu team muon doi convention app name hoac default URL.
- Xem `.env.example` de biet app name va API URL dang lay tu dau.
- Chay `flutter pub get`.
- Chay `flutter gen-l10n`.
- Chay app bang dung entrypoint moi truong ban muon dung.

## Chay Theo Moi Truong

- Android Dev: `flutter run --flavor dev -t lib/main_dev.dart --dart-define=APP_NAME=MyApp Dev --dart-define=API_BASE_URL=https://dev.example.com`
- Android Staging: `flutter run --flavor staging -t lib/main_staging.dart --dart-define=APP_NAME=MyApp Staging --dart-define=API_BASE_URL=https://staging.example.com`
- Android Prod: `flutter run --flavor prod -t lib/main_prod.dart --release --dart-define=APP_NAME=MyApp --dart-define=API_BASE_URL=https://api.example.com`
- iOS: lam theo huong dan o `docs/ios-flavors.md`, sau do chay cung `main_*` tuong ung.

Entrypoint hien co:

- `lib/main.dart`
- `lib/main_dev.dart`
- `lib/main_staging.dart`
- `lib/main_prod.dart`

## Cau Hinh API Va Secret

- `APP_NAME` va `API_BASE_URL` dang duoc doc qua `--dart-define` trong `lib/core/config/app_config.dart`.
- `.env.example` chi la file mau onboarding, khong phai noi nen commit secret that.
- Voi production, truyen gia tri tu CI/CD hoac local secret manager thay vi hard-code.

## Stack

- Riverpod cho dependency injection va state management
- GoRouter cho navigation
- Dio cho network layer
- SharedPreferences cho local storage don gian
- Material 3 theme, tach config moi truong

## Cau Truc

```text
lib/
  app/
  core/
    config/
    constants/
    errors/
    logging/
    network/
    result/
    storage/
    theme/
  features/
    home/
      data/
      domain/
      presentation/
    splash/
      presentation/
  l10n/
  router/
  shared/
```

## Nguyen Tac

- Tach `core` cho phan dung chung toan app, khong chua business logic cua tung feature.
- Tach `shared` cho widget/component tai su dung.
- To chuc theo `features` de scale theo domain nghiep vu.
- Tranh hard-code config production trong source code.
- Tranh codegen neu chua that su can, ngoai tru phan Flutter localization.

## Bat Dau

1. Cai Flutter SDK.
2. Chay `flutter pub get`.
3. Chay `flutter gen-l10n`.
4. Chay `flutter run --flavor dev -t lib/main_dev.dart`.

## CI Mau

- GitHub Actions sample co san o `.github/workflows/flutter-ci.yml`.
- Job mac dinh chay `flutter pub get`, `flutter gen-l10n`, `flutter analyze`, `flutter test`.

## Flavor Ghi Chu

- Android product flavors da duoc noi o `android/app/build.gradle.kts` va `android/app/src/main/AndroidManifest.xml`.
- iOS shared schemes va build configurations da duoc wire trong project. Chi tiet o `docs/ios-flavors.md`.

## Goi Y Mo Rong

- Them layer auth/session neu app co dang nhap.
- Them remote config, crash reporting, analytics theo nhu cau san pham.
- Tach config build signing theo tung moi truong.
