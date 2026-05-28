import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:unitask/app/theme/preview.dart';
import 'package:unitask/ui/common/subject_label.dart';

@AppThemePreview(group: 'Items', name: 'TaskCard')
Widget preview() {
  return TaskCard(
    onChecked: (value) {},
    onSelect: () {},
    checked: false,
    title: 'Unitask 끝내기',
    date: DateTime.now().copyWith(month: 6, day: 4),
    category: const SubjectLabel(text: 'Flutter'),
  );
}

class TaskCard extends StatelessWidget {
  final bool checked;
  final String title;
  final DateTime date;
  final VoidCallback? onSelect;
  final Function(bool? value)? onChecked;
  final Widget category;

  const TaskCard({
    super.key,
    required this.checked,
    required this.title,
    required this.date,
    this.onSelect,
    this.onChecked,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final dDay = date.difference(DateTime.now()).inDays;
    final dDayColor = switch (dDay) {
      <= 3 => Colors.red, // 3일남음
      <= 7 => Colors.orange, // 7일남음
      _ => Colors.black, // 기본
    };
    // CardThemeData();
    return Card(
      child: Container(
        height: 120,
        padding: const .symmetric(horizontal: 12, vertical: 6),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                category,
                Checkbox(
                  onChanged: onChecked,
                  value: checked,
                  visualDensity: .compact,
                  fillColor: .resolveWith(
                    (status) => status.contains(WidgetState.selected)
                        ? Colors.blue
                        : const Color(0xFFF3F4F6),
                  ),
                  shape: RoundedRectangleBorder(borderRadius: .circular(5)),
                  side: const BorderSide(color: Colors.transparent),
                  materialTapTargetSize: .shrinkWrap,
                ),
              ],
            ),
            Text(
              title,
              overflow: .ellipsis,
              maxLines: 1,
              style: TextStyle(fontSize: 15, fontWeight: .bold),
            ),
            Row(
              spacing: 5,
              children: [
                Icon(
                  LucideIcons.calendarRange,
                  size: 12,
                  // TODO : 아이콘 색상설정은 아래와 같음
                  // - <= D-3 : 빨강
                  // - <= D-7 : 주황
                  // -  > D-7 : 검정
                ),
                Text(
                  DateFormat('yyyy.MM.dd').format(date),
                  style: TextStyle(fontSize: 12, color: dDayColor),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
