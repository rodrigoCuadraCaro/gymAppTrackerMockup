import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gym_crm/features/welcome/presentation/widgets/welcome_animated_texts.dart';

class WelcomeHeader extends StatefulWidget {
  const WelcomeHeader({super.key});

  @override
  State<WelcomeHeader> createState() => _WelcomeState();
}

class _WelcomeState extends State<WelcomeHeader> {
  bool isFinished = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              isFinished ? 'Tu Gimnasio' : 'Con CRM Administra',
              style: GoogleFonts.openSans(
                textStyle: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
              ),
              softWrap: true,
            ),
          ),
          AnimatedTextKit(
            isRepeatingAnimation: false,
            repeatForever: false,
            pause: Duration(milliseconds: 25),
            animatedTexts: animatedTexts,
            onNextBeforePause: (index, isLast) {
              if (index == 2) {
                setState(() {
                  isFinished = true;
                });
              }
            },
          ),
        ],
      ),
    );
  }
}
