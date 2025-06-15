import 'package:flutter/material.dart';
import 'package:gym_crm/core/theme/text/app_text_theme.dart';
import 'package:gym_crm/features/home/widgets/day_progress.dart';

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mi semana',
                  style: AppText.subhead(
                    context,
                    styleOverride: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    DayProgress(dayInitial: 'L', progress: 1),
                    DayProgress(dayInitial: 'M', progress: 0.5),
                    DayProgress(dayInitial: 'M', progress: 1),
                    DayProgress(dayInitial: 'J', progress: 1),
                    DayProgress(dayInitial: 'V', progress: 0.75),
                    DayProgress(dayInitial: 'S', progress: 0.9),
                    DayProgress(dayInitial: 'D', progress: 0.6),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            Expanded(
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Entrenamiento \npor dia',
                        style: AppText.caption(
                          context,
                          styleOverride: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        textAlign: TextAlign.start,
                      ),
                      Text(
                        '2.5 Horas',
                        style: AppText.subhead(
                          context,
                          styleOverride: TextStyle(
                            fontSize: 23.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Entrenamiento \npor semana',
                        style: AppText.caption(
                          context,
                          styleOverride: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        textAlign: TextAlign.start,
                      ),
                      Text(
                        '7 dias',
                        style: AppText.subhead(
                          context,
                          styleOverride: TextStyle(
                            fontSize: 23.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        SizedBox(
          width: double.maxFinite,
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Progreso de objetivo',
                    style: AppText.subhead(
                      context,
                      styleOverride: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Text(
                    '75%',
                    style: AppText.caption(
                      context,
                      styleOverride: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
