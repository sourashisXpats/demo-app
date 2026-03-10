import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'dart:ui';

import '../../../../../../extensions/padding_extension.dart';
import '../../../../../animations/tap_animations/bouncy_tap_animation.dart';
import '../../../../config/colors.dart';


// --- search button ---
Widget searchButton({
  required VoidCallback onTap,
  double size = 50,
}) {
  return BouncyTapAnimation(
    onTap: onTap,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(size / 2),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          height: size,
          width: size,
          decoration: BoxDecoration(
            color: AppColors.surfaceDark.withAlpha(180),
            borderRadius: BorderRadius.circular(size / 2),
            border: Border.all(
              color: AppColors.white.withAlpha(30),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(50),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Icon(
              Icons.search_rounded,
              color: AppColors.white,
              size: 22,
            ),
          ),
        ),
      ),
    ),
  ).paddingOnlyRight(val: 12);
}

// --- avatar ---
Widget avatar({
  required String url,
  double size = 50,
}) =>
    ClipRRect(
      borderRadius: BorderRadius.circular(size / 2),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          height: size,
          width: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.surfaceDark.withAlpha(180),
            border: Border.all(
              color: AppColors.white.withAlpha(30),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(50),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipOval(
            child: CachedNetworkImage(
              height: size,
              width: size,
              imageUrl: url,
              fit: BoxFit.cover,
              errorWidget: (context, url, error) => _placeholder(size),
              placeholder: (context, url) => _placeholder(size),
            ),
          ),
        ),
      ),
    ).paddingOnlyRight(val: 16);

Widget _placeholder(double size) => Container(
      height: size,
      width: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.transparent,
      ),
      child: Center(
        child: Icon(
          Icons.person_rounded,
          color: AppColors.textSecondary,
          size: size * 0.6,
        ),
      ),
    );
