import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  // 🔐 CREDENCIALES VÁLIDAS (email -> password)
  // Edita aquí para agregar/quitar usuarios permitidos.
  static const Map<String, String> allowedUsers = {
    'admin@mail.com': 'Admin123',
    'user@mail.com': 'User1234',
  };

  void toggleRememberMe(bool newValue) {
    emit(state.copyWith(isRememberMeChecked: newValue));
  }

  Future<void> login({required String email, required String password}) async {
    final normalizedEmail = email.trim().toLowerCase();

    // Validaciones básicas de forma (siguen activas)
    if (!_isValidEmail(normalizedEmail)) {
      emit(
        state.copyWith(
          status: LoginStatus.error,
          errorMessage: 'Email inválido.',
        ),
      );
      emit(state.copyWith(status: LoginStatus.initial, errorMessage: null));
      return;
    }
    if (password.isEmpty) {
      emit(
        state.copyWith(
          status: LoginStatus.error,
          errorMessage: 'La contraseña es obligatoria.',
        ),
      );
      emit(state.copyWith(status: LoginStatus.initial, errorMessage: null));
      return;
    }

    emit(state.copyWith(status: LoginStatus.loading, errorMessage: null));
    await Future.delayed(const Duration(milliseconds: 600)); // pequeño feedback

    // ✅ LÓGICA DE ACCESO ESTRICTA: solo si coincide exactamente
    final ok = allowedUsers[normalizedEmail] == password;

    if (ok) {
      emit(state.copyWith(status: LoginStatus.success));
      // Opcional: volver a initial después para reiniciar el ciclo
      emit(state.copyWith(status: LoginStatus.initial));
    } else {
      emit(
        state.copyWith(
          status: LoginStatus.error,
          errorMessage: 'Credenciales incorrectas.',
        ),
      );
      emit(state.copyWith(status: LoginStatus.initial, errorMessage: null));
    }
  }

  bool _isValidEmail(String value) {
    final reg = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[a-zA-Z]{2,}$');
    return reg.hasMatch(value);
  }
}
