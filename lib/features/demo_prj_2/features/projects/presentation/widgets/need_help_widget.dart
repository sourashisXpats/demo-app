import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:flutter_demo/extensions/padding_extension.dart';
import 'package:flutter_demo/features/animations/tap_animations/bouncy_tap_animation.dart';
import 'package:flutter_demo/features/demo_prj_2/config/colors.dart';

Widget needHelpWidget({
  required VoidCallback onTap,
}) =>
    _background(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.white.withAlpha(30),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.support_agent_rounded, color: AppColors.white, size: 22),
            ),
            const SizedBox(width: 12),
            Text(
              'Need help immediately?',
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Our live chat agents are available 24/7 for urgent matters.',
          style: TextStyle(
            color: AppColors.white.withAlpha(200),
            fontSize: 15,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 20),
        _startLiveChatButton(onTap: onTap)
      ],
    ).paddingAll(val: 24));

Widget _background({required Widget child}) =>
    ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  colors: [Color(0xFF0f172a), Color(0xFF0d1b3e)],
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                ),
                border: Border.all(
                  color: AppColors.white.withAlpha(20),
                  width: 1.5,
                ),
              ),
              child: child,
            ),
            // Decorative glow circles
            Positioned(
              bottom: -50,
              right: -40,
              child: Container(
                height: 160,
                width: 160,
                decoration: BoxDecoration(
                  color: AppColors.primary.withAlpha(80),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              top: -30,
              left: -20,
              child: Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  color: AppColors.statusPurple.withAlpha(40),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );

Widget _startLiveChatButton({required VoidCallback onTap}) =>
    BouncyTapAnimation(
      onTap: onTap,
      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.white.withAlpha(60),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chat_bubble_rounded, color: const Color(0xFF0f172a), size: 18),
            const SizedBox(width: 10),
            const Text(
              "Start Live Chat",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0f172a),
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
