import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gym_crm/features/welcome/bloc/welcome_bloc.dart';
import 'package:gym_crm/features/welcome/presentation/welcome_step_email.dart';
import 'package:gym_crm/features/welcome/presentation/welcome_step_initial.dart';
import 'package:gym_crm/features/welcome/presentation/welcome_step_middle.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WelcomeBloc, WelcomeState>(
      listener: (context, state) {
        if (state.status == WelcomeStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage ?? 'Error'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        switch (state.currentIndex) {
          case 0:
            return const WelcomeStepInitial();
          case 1:
            return const WelcomeStepMiddle();
          case 2:
            return const WelcomeStepEmail();
          default:
            return const WelcomeStepInitial();
        }
      },
    );
  }
}
