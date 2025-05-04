import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

List<TypewriterAnimatedText> animatedTexts = [
  TypewriterAnimatedText(
    'EVENTOS',
    textStyle: GoogleFonts.openSans(
      textStyle: TextStyle(fontSize: 35, fontWeight: FontWeight.w900),
    ),
    speed: Duration(milliseconds: 100),
  ),
  TypewriterAnimatedText(
    'SUSCRIPCIONES',
    textStyle: GoogleFonts.openSans(
      textStyle: TextStyle(fontSize: 35, fontWeight: FontWeight.w900),
    ),
    speed: Duration(milliseconds: 100),
  ),
  TypewriterAnimatedText(
    'ACCESOS',
    textStyle: GoogleFonts.openSans(
      textStyle: TextStyle(fontSize: 35, fontWeight: FontWeight.w900),
    ),
    speed: Duration(milliseconds: 100),
  ),
  TypewriterAnimatedText(
    'Comienza Ahora!',
    textStyle: GoogleFonts.openSans(
      textStyle: TextStyle(
        fontSize: 35,
        color: Colors.deepOrange,
        fontWeight: FontWeight.w900,
      ),
    ),
    speed: Duration(milliseconds: 100),
  ),
];
