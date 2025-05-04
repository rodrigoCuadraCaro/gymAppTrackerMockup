import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gym_crm/features/welcome/presentation/bloc/welcome_bloc.dart';
import 'package:gym_crm/features/welcome/presentation/widgets/welcome_header.dart';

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
        return Column(
          children: [
            const WelcomeHeader(),
            const SizedBox(height: 5),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                width: double.infinity,
                child: SingleChildScrollView(
                  child: switch (state.status) {
                    WelcomeStatus.initial => const Center(
                      child: Text('Bienvenido'),
                    ),
                    WelcomeStatus.loading => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    WelcomeStatus.loaded => ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.plans.length,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black, width: 2),
                          ),
                          padding: const EdgeInsets.all(16),
                          margin: const EdgeInsets.only(bottom: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  state.plans[index].name,
                                  style: const TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  softWrap: true,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(state.plans[index].description),
                            ],
                          ),
                        );
                      },
                    ),
                    // TODO: Handle this case.
                    WelcomeStatus.empty => Text('no hay planes disponibles'),
                    // TODO: Handle this case.
                    WelcomeStatus.error => Text('Error'),
                    // TODO: Handle this case.
                    WelcomeStatus.success => Text('Success'),
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
