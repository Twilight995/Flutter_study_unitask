import 'package:flutter/material.dart';
import 'package:unitask/app/theme/preview.dart';

@AppThemePreview(group: 'Buttons', name: 'SelectableChip')
Widget preview() => const Wrap(
  spacing: 10,
  runSpacing: 10,
  children: [
    SelectableChipStateful(name: '전체'),
    SelectableChipStateful(name: '진행중'),
    SelectableChipStateful(name: '완료'),
  ],
);

class SelectableChip extends StatelessWidget {
  final String name;
  final bool selected;
  final VoidCallback? onTap;

  const SelectableChip({
    super.key,
    required this.name,
    this.onTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const .symmetric(vertical: 5, horizontal: 14),
        decoration: BoxDecoration(
          color: selected ? Colors.blue : Colors.grey.shade200,
          borderRadius: .circular(50),
        ),
        child: Text(
          name,
          style: TextStyle(
            fontSize: 16,
            fontWeight: selected ? .bold : null,
            color: selected ? Colors.white : null,
          ),
        ),
      ),
    );
  }
}

class SelectableChipStateful extends StatefulWidget {
  final String name;
  const SelectableChipStateful({super.key, required this.name});

  @override
  State<SelectableChipStateful> createState() => _SelectableChipStatefulState();
}

class _SelectableChipStatefulState extends State<SelectableChipStateful> {
  bool selected = false;

  @override
  Widget build(BuildContext context) {
    return SelectableChip(
      name: widget.name,
      selected: selected,
      onTap: () => setState(() => selected = !selected),
    );
  }
}
