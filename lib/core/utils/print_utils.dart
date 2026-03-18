import 'package:flutter/foundation.dart';

class PrintUtils {
  /// Print long strings that exceed Flutter's print limit
  /// Wraps text to avoid truncation in console
  static void printWrapped(String text) {
    final pattern = RegExp('.{1,800}'); // 800 chars per line
    pattern.allMatches(text).forEach((match) {
      debugPrint(match.group(0));
    });
  }

  /// Print formatted JSON
  static void printJson(dynamic json) {
    printWrapped(json.toString());
  }
}
