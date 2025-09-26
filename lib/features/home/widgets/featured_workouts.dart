import 'package:flutter/material.dart';
import 'package:gym_crm/core/theme/text/app_text_theme.dart';

class FeaturedWorkouts extends StatelessWidget {
  const FeaturedWorkouts({super.key});

  @override
  Widget build(BuildContext context) {
    List<FeaturedWorkout> featuredWorkouts = [
      FeaturedWorkout(
        title: 'Entrenamiento de Fuerza',
        imageUrl:
            'https://media.revistagq.com/photos/65b12cd1df908a3c3a4d7373/16:9/w_2240,c_limit/fitness%20portada.jpg',
      ),
      FeaturedWorkout(
        title: 'Cardio Intensivo',
        imageUrl:
            'https://media.revistagq.com/photos/65b12cd1df908a3c3a4d7373/16:9/w_2240,c_limit/fitness%20portada.jpg',
      ),
      FeaturedWorkout(
        title: 'Yoga y Flexibilidad',
        imageUrl:
            'https://media.revistagq.com/photos/65b12cd1df908a3c3a4d7373/16:9/w_2240,c_limit/fitness%20portada.jpg',
      ),
    ];
    return SingleChildScrollView(
      physics: ClampingScrollPhysics(),
      scrollDirection: Axis.horizontal,
      child: Row(
        children:
            featuredWorkouts.map((workout) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: SizedBox(
                  width: 250,
                  height: 200, // <- altura fija para igualar todas
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          workout.imageUrl,
                          width: 250,
                          height: 135,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 5),
                      SizedBox(
                        height: 25, // <-- reserva espacio fijo para el texto
                        child: Text(
                          workout.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.subhead(
                            context,
                            styleOverride: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 25, // <-- reserva espacio fijo para el texto
                        child: Text(
                          '45 minutos',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.subhead(
                            context,
                            styleOverride: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
      ),
    );
  }
}

class FeaturedWorkout {
  final String title;
  final String imageUrl;

  FeaturedWorkout({required this.title, required this.imageUrl});
}
