import 'package:flutter/material.dart';

class InputFormField extends StatefulWidget {
  final String hintText;
  final Icon fieldIcon;
  final bool value;
  final TextEditingController? controller;

  const InputFormField({
    super.key,
    required this.hintText,
    this.controller,
    required this.fieldIcon,
    required this.value,
  });

  @override
  State<InputFormField> createState() => _InputFormFieldState();
}

class _InputFormFieldState extends State<InputFormField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      decoration: InputDecoration(
        hintText: widget.hintText,
        prefixIcon: widget.fieldIcon,
      ),
      obscureText: widget.value,
    );
  }
}
