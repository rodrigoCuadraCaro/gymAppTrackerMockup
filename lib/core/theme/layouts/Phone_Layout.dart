import 'package:flutter/material.dart';

class PhoneLayout extends StatelessWidget {
  const PhoneLayout({super.key, required this.body, required this.appBar});

  final Widget body;
  final AppBar appBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      body: SafeArea(
        child: Padding(padding: const EdgeInsets.all(16), child: body),
      ),
    );
  }
}
