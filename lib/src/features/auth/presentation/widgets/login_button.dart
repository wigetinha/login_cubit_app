import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../application/login_state.dart';
import '../../application/login_cubit.dart';

/// Botón inteligente: deshabilita y muestra loader cuando status=loading (Reto 3)
class LoginButton extends StatelessWidget {
  final VoidCallback onPressed;
  final GlobalKey<FormState> formKey;

  const LoginButton({
    super.key,
    required this.onPressed,
    required this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (p, c) => p.status != c.status,
      builder: (context, state) {
        final isLoading = state.status == LoginStatus.loading;
        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: isLoading
                ? null
                : () {
                    // seguridad extra: validar aquí también
                    if (formKey.currentState!.validate()) {
                      onPressed();
                    }
                  },
            child: isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Login'),
          ),
        );
      },
    );
  }
}
