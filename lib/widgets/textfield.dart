import 'package:flutter/material.dart';

class TextfieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final String lable;
  final IconData iconn;
  const TextfieldWidget({
    super.key,
    required this.controller,
    required this.lable,
    required this.iconn,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "plz enter this field";
        }
        return null;
      },
      controller: controller,
      decoration: InputDecoration(
        label: Text(lable),
        prefix: Icon(iconn),
        border: OutlineInputBorder(),
      ),
    );
  }
}
