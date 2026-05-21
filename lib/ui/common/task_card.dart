import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:unitask/app/theme/preview.dart';

@AppThemePreview(group: 'Items', name: 'TaskCard')
Widget preview() {
  return TaskCard(
    onChecked: (value) {},
    onSelect: () {},
    checked: false,
    title: 'Flutter 개발',
    date: DateTime.now(),
    category: Container(width: 30, height: 15, color: Colors.blue),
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
    CardThemeData();
    return Card(
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              category,
              Checkbox.adaptive(onChanged: onChecked, value: checked),
            ],
          ),
          Text(title),
          Row(
            spacing: 5,
            children: [
              Icon(
                LucideIcons.calendar,
                // TODO : 아이콘 색상설정은 아래와 같음
                // - <= D-3 : 빨강
                // - <= D-7 : 주황
                // -  > D-7 : 검정
              ),
              Text(
                '', //TODO: intl 라이브러리 사용해서 TimeFormat 해야함
              ),
            ],
          ),
        ],
      ),
    );
  }
}
