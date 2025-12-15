import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TextFiled extends StatelessWidget {
  final TextEditingController Controller;
  final String lebelText;
  final FormFieldValidator validator;
  const TextFiled({
    super.key,
    required this.Controller,
    required this.lebelText,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: Controller,
      decoration: InputDecoration(
        labelText: lebelText,
        border: const OutlineInputBorder(),
      ),
      validator: validator,
    );
  }
}
