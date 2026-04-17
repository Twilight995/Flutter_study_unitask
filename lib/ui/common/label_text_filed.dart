import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class LabelTextFiled extends StatefulWidget {
  final TextEditingController? controller;
  final String label;
  final String? hintText;
  final IconData? icon;
  final bool enableObscure;

  const LabelTextFiled({
    super.key,
    this.controller,
    required this.label,
    this.hintText,
    this.enableObscure = false,
    this.icon,
  });

  @override
  State<LabelTextFiled> createState() => _LabelTextFiledState();
}

class _LabelTextFiledState extends State<LabelTextFiled> {
  late bool obscureText = widget.enableObscure;

  void switchObscure() {
    setState(() {
      obscureText = !obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.label, style: const TextStyle(fontWeight: FontWeight.bold)),
        TextField(
          controller: widget.controller,
          obscureText: obscureText,
          decoration: InputDecoration(
            prefixIcon: Icon(widget.icon),
            suffixIcon: InkWell(
              onTap: switchObscure,
              child: Icon(
                obscureText ? LucideIcons.eyeClosed : LucideIcons.eye,
              ),
            ),
            hintText: widget.hintText,
          ),
        ),
      ],
    );
  }
}
