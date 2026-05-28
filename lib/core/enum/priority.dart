import 'package:flutter/material.dart';

enum Priority { high, mid, low }

extension PriorityExtension on Priority {
  Color get primary => switch (this) {
    .high => Colors.red,
    .mid => Colors.amber,
    .low => Colors.green,
  };

  Color get secondary => switch (this) {
    .high => Color(0xFFFEE2E2),
    .mid => Color(0xFFFEF3F7),
    .low => Color(0xFFDCFCE7),
  };

  // i18n 을 연결
  String get title => switch (this) {
    .high => '높음',
    .mid => '보통',
    .low => '낮음',
  };
}
