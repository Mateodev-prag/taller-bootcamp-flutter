import 'dart:io';
import 'package:flutter/foundation.dart';

class PlatformInfo {
  static String get currentPlatform {
    if (kIsWeb) return 'Web';
    if (Platform.isAndroid) return 'Android';
    if (Platform.isIOS) return 'iOS';
    if (Platform.isWindows) return 'Windows';
    if (Platform.isMacOS) return 'macOS';
    if (Platform.isLinux) return 'Linux';
    return 'Unknown';
  }

  static String get platformIcon {
    if (kIsWeb) return '🌐';
    if (Platform.isAndroid) return '🤖';
    if (Platform.isIOS) return '🍎';
    if (Platform.isWindows) return '🪟';
    if (Platform.isMacOS) return '💻';
    if (Platform.isLinux) return '🐧';
    return '❓';
  }
}