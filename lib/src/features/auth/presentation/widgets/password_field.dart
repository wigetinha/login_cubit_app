import 'package:flutter/material.dart';

/// StatefulWidget para manejar la visibilidad local de la contraseña (UI efímera).
class PasswordField extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final void Function(String)? onSubmitted;

  const PasswordField({
    super.key,
    required this.controller,
    required this.focusNode,
    this.onSubmitted,
  });

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      obscureText: _obscure,
      textInputAction: TextInputAction.done,
      decoration: InputDecoration(
        labelText: 'Password',
        suffixIcon: IconButton(
          icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
          onPressed: () => setState(() => _obscure = !_obscure),
          tooltip: _obscure ? 'Mostrar' : 'Ocultar',
        ),
      ),
      validator: (value) {
        final v = value ?? '';
        if (v.isEmpty) return 'Ingrese su contraseña';
        if (v.length < 6) return 'Mínimo 6 caracteres';
        // Validación extra con RegExp (ejemplo: al menos una letra y un dígito) - Reto 1
        final hasLetter = RegExp(r'[A-Za-z]').hasMatch(v);
        final hasDigit = RegExp(r'\d').hasMatch(v);
        if (!hasLetter || !hasDigit) {
          return 'Debe contener letras y números';
        }
        return null;
      },
      onFieldSubmitted: widget.onSubmitted, // Reto 1
    );
  }
}
