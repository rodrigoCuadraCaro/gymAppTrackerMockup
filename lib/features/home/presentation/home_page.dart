import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gym_crm/core/blocs/auth/auth_bloc.dart';
import 'package:gym_crm/core/theme/text/app_text_theme.dart';
import 'package:gym_crm/features/home/widgets/featured_workouts.dart';
import 'package:gym_crm/features/home/widgets/home_dashboard.dart';
import 'package:gym_crm/features/home/widgets/subscription_quick_access.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 7),
                child: Text(
                  'Ejercicios destacados',
                  style: AppText.headline(
                    context,
                    styleOverride: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              FeaturedWorkouts(),
              const SizedBox(height: 10),
              HomeDashboard(),
              const SizedBox(height: 10),
              SubscriptionQuickAccess(),
            ],
          ),
        );
      },
    );
  }
}
