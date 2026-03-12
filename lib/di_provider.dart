import 'package:flutter/material.dart';

class DiProvider extends StatelessWidget {
  const DiProvider({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return child;
  }
}
