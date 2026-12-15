# flutter_app_badge

[![Pub](https://img.shields.io/pub/v/flutter_app_badge.svg)](https://pub.dev/packages/flutter_app_badge)

Flutter-плагин, который ставит число на иконку приложения в iOS. Форк [flutter_app_badger](https://pub.dev/packages/flutter_app_badger): реализации для других платформ убраны в 2.0.0.

Используется в [venus-flutter](https://github.com/DigitalInnovationGroup/venus-flutter), клиенте **Venus Agency**: на иконке показывается общий счётчик непрочитанного (`lib/asset/badge/notifier.dart`), при выходе из аккаунта счётчик сбрасывается.

<p align="center">
  <img src="https://raw.githubusercontent.com/nazarpunk/flutter_app_badge/master/assets/ios.png" alt="iOS badge" width="300">
</p>

## API

```dart
import 'package:flutter_app_badge/flutter_app_badge.dart';

FlutterAppBadge.count(5); // поставить
FlutterAppBadge.count(0); // убрать
```

На Web, Android и других платформах вызов ничего не делает и ошибки не даёт. Отрицательные значения превращаются в `0`.

## Настройка iOS

Для бейджа нужно разрешение на уведомления. Плагин запрашивает его сам при каждом вызове `count()`.

Включите Remote notifications: в Xcode это Signing & Capabilities → Background Modes. Либо добавьте в `ios/Runner/Info.plist`:

```xml
<key>UIBackgroundModes</key>
<array>
    <string>remote-notification</string>
</array>
```

## Устройство

- `lib/flutter_app_badge.dart` — Dart-API, MethodChannel `nazarpunk/flutter_app_badge`.
- `ios/flutter_app_badge/` — нативная часть на Objective-C: ставит `UIApplication.applicationIconBadgeNumber`. Поддерживаются Swift Package Manager (`Package.swift`) и CocoaPods (`flutter_app_badge.podspec`).
- `example/` — демо-приложение.

Зависимостей, кроме Flutter, нет.

## Подключение

В venus-flutter плагин подключён по относительному пути, поэтому репозиторий должен лежать рядом с проектом:

```yaml
flutter_app_badge:
  path: ../flutter_app_badge
```

Плагин опубликован и на pub.dev: `flutter_app_badge: ^2.0.3`.
