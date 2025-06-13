import 'package:flutter/material.dart';

class PhoneLayout extends StatelessWidget {
  const PhoneLayout({super.key, required this.body, this.appBar});

  final Widget body;
  final AppBar? appBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar ?? null,
      body: SafeArea(
        child: Padding(padding: const EdgeInsets.all(16), child: body),
      ),
    );
  }
}

class PhoneLayoutFullScreen extends StatelessWidget {
  const PhoneLayoutFullScreen({super.key, required this.body, this.appBar});

  final Widget body;
  final AppBar? appBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: appBar ?? null, body: body);
  }
}
