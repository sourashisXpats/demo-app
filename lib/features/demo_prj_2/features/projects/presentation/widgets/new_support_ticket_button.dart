import 'package:flutter/material.dart';
import 'dart:ui';

import '../../../../../animations/tap_animations/bouncy_tap_animation.dart';
import '../../../../config/colors.dart';

Widget addNewSupportTicketButton(
    BuildContext context, {
      required VoidCallback onTap,
    }) =>
    BouncyTapAnimation(
      onTap: onTap,
      child: Stack(
        children: [
          // Main button
          Container(
            height: 64,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primary,
                  AppColors.primaryDark,
                  const Color(0xFF0a4a94),
                ],
                stops: const [0.0, 0.6, 1.0],
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                  color: AppColors.white.withAlpha(40), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withAlpha(130),
                  blurRadius: 22,
                  offset: const Offset(0, 8),
                  spreadRadius: 1,
                ),
                BoxShadow(
                  color: AppColors.primary.withAlpha(50),
                  blurRadius: 6,
                  offset: const Offset(-2, -2),
                ),
              ],
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: AppColors.white.withAlpha(30),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.add_rounded,
                        color: AppColors.white, size: 18),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'New Support Ticket',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.3,
                        ),
                  ),
                ],
              ),
            ),
          ),
          // Shimmer highlight
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 28,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.white.withAlpha(25),
                    AppColors.white.withAlpha(0),
                  ],
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18),
                ),
              ),
            ),
          ),
        ],
      ),
    );
