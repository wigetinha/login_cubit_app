import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../application/login_cubit.dart';
import '../../application/login_state.dart';

class RememberMeTile extends StatelessWidget {
  const RememberMeTile({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (p, c) => p.isRememberMeChecked != c.isRememberMeChecked,
      builder: (context, state) {
        return CheckboxListTile(
          title: const Text('Remember Me'),
          value: state.isRememberMeChecked,
          onChanged: (v) =>
              context.read<LoginCubit>().toggleRememberMe(v ?? false),
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
        );
      },
    );
  }
}
