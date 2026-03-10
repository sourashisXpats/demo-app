import 'package:flutter/material.dart';

import 'hourglass_loading_animation.dart';

class HourglassLoadingScreen extends StatelessWidget {
  const HourglassLoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: HourglassLoadingAnimation(
          size: 100,
        ),
      ),
    );
  }
}
