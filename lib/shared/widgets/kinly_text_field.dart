import 'package:flutter/material.dart';

import '../../core/constants/colours.dart';

class KinlyTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final int maxLines;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool autofocus;

  const KinlyTextField({
    super.key,
    this.controller,
    required this.hintText,
    this.onChanged,
    this.maxLines = 1,
    this.keyboardType,
    this.textInputAction,
    this.autofocus = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      maxLines: maxLines,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofocus: autofocus,
      style: const TextStyle(
        fontSize: 16,
        color: KinlyColours.brownWarm,
      ),
      decoration: InputDecoration(hintText: hintText),
    );
  }
}