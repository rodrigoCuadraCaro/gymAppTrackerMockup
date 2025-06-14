import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gym_crm/core/blocs/auth/auth_bloc.dart';
import 'package:gym_crm/core/theme/text/app_text_theme.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return Column(
          children: [
            Text(state.user?.name ?? 'xd', style: AppText.headline(context)),
            Text(state.user?.email ?? 'xd', style: AppText.headline(context)),
          ],
        );
      },
    );
  }
}
