import 'package:flutter/material.dart';

class EmailField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final void Function(String)? onSubmitted;

  const EmailField({
    super.key,
    required this.controller,
    required this.focusNode,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next, // Reto 1
      decoration: const InputDecoration(labelText: 'Email Address'),
      validator: (value) {
        final text = (value ?? '').trim();
        final reg = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[a-zA-Z]{2,4}$');
        if (text.isEmpty) return 'Ingrese su email';
        if (!reg.hasMatch(text)) return 'Ingrese un email válido';
        return null;
      },
      onFieldSubmitted: onSubmitted, // Reto 1
    );
  }
}
