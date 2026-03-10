import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:flutter_demo/extensions/padding_extension.dart';
import 'package:flutter_demo/features/animations/tap_animations/bouncy_tap_animation.dart';
import 'package:flutter_demo/features/demo_prj_2/config/colors.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/presentation/widgets/project_folder_list_tile.dart';

Widget projectInvoiceListTile(
  BuildContext context, {
  required VoidCallback onTap,
}) =>
    ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.surfaceDark.withAlpha(220),
                AppColors.surface.withAlpha(180),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.white.withAlpha(25), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(60),
                blurRadius: 20,
                offset: const Offset(0, 8),
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            children: [
              // --- Invoice Title and Amount ---
              _invoiceTitleAndAmount(
                projectName: 'TechCorp Website Redesign',
                projectStatus: 'Active',
                invoiceCount: 3,
                totalValue: 4500.00,
              ).paddingAll(val: 20),

              // divider
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    AppColors.white.withAlpha(0),
                    AppColors.white.withAlpha(30),
                    AppColors.white.withAlpha(0),
                  ]),
                ),
              ),

              _invoice(context,
                      invoiceNumber: 'INV-2023-001',
                      date: 'Oct 24, 2023',
                      price: 5200,
                      status: 'pending',
                      statusColor: AppColors.statusPending,
                      onTap: onTap)
                  .paddingAll(val: 18),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    AppColors.white.withAlpha(0),
                    AppColors.white.withAlpha(30),
                    AppColors.white.withAlpha(0),
                  ]),
                ),
              ),

              _invoice(context,
                      invoiceNumber: 'INV-2023-002',
                      date: 'Oct 25, 2023',
                      price: 200,
                      status: 'paid',
                      statusColor: AppColors.statusSuccess,
                      onTap: onTap)
                  .paddingAll(val: 18),
            ],
          ),
        ),
      ),
    );

Widget _invoice(
  BuildContext context, {
  required String invoiceNumber,
  required String date,
  required double price,
  required String status,
  required Color statusColor,
  required VoidCallback onTap,
}) =>
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 1st part — number & date
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              invoiceNumber,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              date,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        const Spacer(),
        // 2nd part — price & status
        Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '\$${price.toStringAsFixed(2)}',
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            statusLabel(status: status, statusColor: statusColor),
          ],
        ),
        // 3rd part — arrow
        BouncyTapAnimation(
          onTap: onTap,
          child: Container(
            margin: const EdgeInsets.only(left: 12),
            height: 32,
            width: 32,
            decoration: BoxDecoration(
              color: AppColors.white.withAlpha(15),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.white.withAlpha(25), width: 1),
            ),
            child: const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );

Widget _invoiceTitleAndAmount({
  required String projectName,
  required String projectStatus,
  required int invoiceCount,
  required double totalValue,
}) =>
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                projectName,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                '${projectStatus.toUpperCase()} · $invoiceCount INVOICES',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '\$${totalValue.toStringAsFixed(2)}',
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'Total Value',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 11,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ],
    );
