import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gym_crm/core/theme/text/app_text_theme.dart';
import 'package:gym_crm/features/welcome/bloc/welcome_bloc.dart';
import 'package:lottie/lottie.dart';

class WelcomeStepMiddle extends StatelessWidget {
  const WelcomeStepMiddle({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WelcomeBloc, WelcomeState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Consulta tu subscripción y accede a tu gym con tu credencial virtual!',
                style: AppText.headline(context),
              ),
              const SizedBox(height: 30),
              Lottie.asset(
                'assets/lottie/woman_bench.json',
                height: 300,
                width: 358,
                backgroundLoading: true,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(double.maxFinite, 55),
                ),
                onPressed: () {
                  context.read<WelcomeBloc>().add(const NextStepEvent());
                },
                child: Text('Siguiente'),
              ),
            ],
          ),
        );
      },
    );
  }
}
