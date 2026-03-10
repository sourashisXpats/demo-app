import 'package:flutter/material.dart';
import 'dart:ui';

import '../../../../../animations/tap_animations/bouncy_tap_animation.dart';
import '../../../../config/colors.dart';


Widget filterTextButton({
  required VoidCallback onTap,
}) =>
    BouncyTapAnimation(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.surfaceDark.withAlpha(160),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.primary.withAlpha(80),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Filter',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  Icons.filter_list_rounded,
                  color: AppColors.primary,
                  size: 16,
                )
              ],
            ),
          ),
        ),
      ),
    );
