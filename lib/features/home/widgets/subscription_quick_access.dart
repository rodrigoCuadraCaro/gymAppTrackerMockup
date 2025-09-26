import 'package:flutter/material.dart';
import 'package:gym_crm/core/theme/colors/app_colors.dart';
import 'package:gym_crm/core/theme/text/app_text_theme.dart';

class SubscriptionQuickAccess extends StatelessWidget {
  const SubscriptionQuickAccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 7),
          child: Text(
            'Subscripciones',
            style: AppText.headline(
              context,
              styleOverride: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            print('Subscription tapped');
          },
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Image.network(
                  'https://uddingstonphysiotherapy.co.uk/wp-content/uploads/bb-plugin/cache/uddingstron-physiotherapy-gym-img-9-portrait-1e856601c1a25da61670f43d981990f1-3j0rgliwn8uf.jpg',
                  width: 45,
                  height: 45,
                  fit: BoxFit.cover,
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Gym Foo',
                      style: AppText.subhead(
                        context,
                        styleOverride: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      'Activo hasta el 20/12/2023',
                      style: AppText.caption(
                        context,
                        styleOverride: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Icon(
                    Icons.arrow_forward_ios,
                    size: 25,
                    color:
                        Theme.of(context).brightness == Brightness.dark
                            ? AppColors.backgroundLight
                            : AppColors.backgroundDark,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
