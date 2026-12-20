# flutter_app_badge

[![Pub](https://img.shields.io/pub/v/flutter_app_badge.svg)](https://pub.dev/packages/flutter_app_badge)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Puts a number on the app icon on iOS. One method, no dependencies except Flutter.

<p align="center">
  <img src="https://raw.githubusercontent.com/DigitalInnovationGroup/flutter_app_badge/master/assets/ios.png" alt="App icon with a badge on iOS" width="450">
</p>

## Install

```yaml
dependencies:
  flutter_app_badge: ^2.0.2
```

Swift Package Manager is supported since 2.0.3, which is not on pub.dev yet:

```yaml
dependencies:
  flutter_app_badge:
    git: https://github.com/DigitalInnovationGroup/flutter_app_badge.git
```

## Use

```dart
import 'package:flutter_app_badge/flutter_app_badge.dart';

FlutterAppBadge.count(5); // show 5
FlutterAppBadge.count(0); // remove the badge
```

- Negative numbers are treated as `0`.
- On Android, Web and desktop the call does nothing and does not throw.

A complete app is in [example](example/lib/main.dart).

## Permission

iOS shows a badge only if the user allows notifications. The plugin asks for the permission on the first call, so make it when the question is expected.

To change the badge from a push while the app is in the background, also turn on **Signing & Capabilities → Background Modes → Remote notifications** in Xcode, or add to `ios/Runner/Info.plist`:

```xml
<key>UIBackgroundModes</key>
<array>
    <string>remote-notification</string>
</array>
```

<details>
<summary>Where it is in Xcode</summary>

![Background Modes in Xcode](https://raw.githubusercontent.com/DigitalInnovationGroup/flutter_app_badge/master/assets/ios-remote-notifications.png)

</details>

## Credits

A fork of [flutter_app_badger](https://pub.dev/packages/flutter_app_badger) with only the iOS part left.
