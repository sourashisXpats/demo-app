import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:flutter_demo/extensions/padding_extension.dart';
import 'package:flutter_demo/features/animations/tap_animations/bouncy_tap_animation.dart';
import 'package:flutter_demo/features/demo_prj_2/config/colors.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/presentation/widgets/project_folder_list_tile.dart';

import 'common_icon_widget.dart';

Widget supportTicketListTile(BuildContext context) => BouncyTapAnimation(
      onTap: () {},
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.surfaceDark.withAlpha(220),
                  AppColors.surface.withAlpha(180),
                ],
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: AppColors.white.withAlpha(25),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(60),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                  spreadRadius: 1,
                ),
              ],
            ),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // --- Left accent bar ---
                  /*Container(
                    width: 4,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.statusSuccess,
                          AppColors.statusSuccess.withAlpha(80),
                        ],
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(18),
                        bottomLeft: Radius.circular(18),
                      ),
                    ),
                  ),*/
                  // --- Content ---
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        commonIcon(
                            icon: Icons.developer_board_rounded,
                            color: AppColors.statusSuccess,
                            size: 22),
                        const SizedBox(width: 14),
                        Expanded(child: _detailsSection(context)),
                        // --- Arrow button ---
                        Container(
                          height: 32,
                          width: 32,
                          decoration: BoxDecoration(
                            color: AppColors.white.withAlpha(12),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: AppColors.white.withAlpha(20),
                              width: 1,
                            ),
                          ),
                          child: Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ).paddingAll(val: 16),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

Widget _detailsSection(BuildContext context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Invoice #402 Payment failed!!',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            Icon(Icons.schedule_rounded,
                size: 12, color: AppColors.textDisabled),
            const SizedBox(width: 4),
            Text(
              "#TK-880 · 12 Oct",
              style: TextStyle(
                color: AppColors.textDisabled,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        statusLabel(
            status: "In Progress", statusColor: AppColors.statusSuccess),
      ],
    );
