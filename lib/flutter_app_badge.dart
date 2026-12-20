import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The number on the app icon.
class FlutterAppBadge {
  static const MethodChannel _channel =
      MethodChannel('nazarpunk/flutter_app_badge');

  /// Shows [count] on the icon, `0` or less removes the badge.
  ///
  /// Does nothing on platforms other than iOS.
  static Future<void> count(int count) {
    if (kIsWeb || !Platform.isIOS) return SynchronousFuture(null);
    if (count < 0) count = 0;
    return _channel.invokeMethod('count', {'count': count});
  }
}
