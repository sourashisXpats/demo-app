import 'package:flutter_demo/extensions/padding_extension.dart';
import 'package:flutter_demo/features/animations/tap_animations/bouncy_tap_animation.dart';
import 'package:flutter_demo/features/demo_prj_2/config/colors.dart';
import 'package:flutter_demo/features/demo_prj_2/config/animations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'dart:ui';

import '../../data/models/invoice_data_model.dart';
import '../../data/models/project_data_model.dart';
import '../../data/models/status_data_model.dart';
import 'common_icon_widget.dart';

class ProjectFolderListtile extends ConsumerWidget {
  final ProjectDataModel project;
  final bool isExpanded;
  final VoidCallback onTap;
  final VoidCallback onToggleExpand;

  const ProjectFolderListtile({
    super.key,
    required this.project,
    required this.isExpanded,
    required this.onToggleExpand,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        // Main project tile
        BouncyTapAnimation(
          onTap: onTap,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(
                height: 110,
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
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: AppColors.white.withAlpha(30),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(60),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                      spreadRadius: 2,
                    ),
                    BoxShadow(
                      color: AppColors.primary.withAlpha(30),
                      blurRadius: 8,
                      offset: const Offset(-2, -2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: _projectNameAndDetails(
                        projectName: project.projectName,
                        icon: project.icon,
                        iconColor: project.iconColor,
                        statusList: project.statusList,
                      ),
                    ),
                    _projectPrice(
                      price: project.price,
                      isExpanded: isExpanded,
                      onTap: onToggleExpand,
                      hasInvoices: project.invoices.isNotEmpty,
                    ),
                  ],
                ).paddingAll(val: 20),
              ),
            ),
          ),
        ),

        // Expanded invoices section with animations
        if (isExpanded && project.invoices.isNotEmpty)
          Column(
            children: [
              const SizedBox(height: 20),
              ...project.invoices.asMap().entries.map((entry) {
                final index = entry.key;
                final invoice = entry.value;

                return Column(
                  children: [
                    _buildInvoiceTile(context, invoice).animate(
                      effects: AppAnimations.slideInLeft(
                        offset: Duration(milliseconds: 80 * index),
                      ),
                    ),
                    if (invoice != project.invoices.last)
                      _buildDividerLine().animate(
                        effects: AppAnimations.fadeIn(
                          offset: Duration(milliseconds: 80 * index + 150),
                        ),
                      ),
                  ],
                );
              }),
            ],
          ),
      ],
    );
  }

  Widget _buildInvoiceTile(BuildContext context, InvoiceDataModel invoice) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: Container(
          height: 90,
          width: double.infinity,
          margin: const EdgeInsets.only(left: 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.surfaceDark.withAlpha(150),
                AppColors.surface.withAlpha(100),
              ],
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppColors.white.withAlpha(20),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(40),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _invoiceNumberAndDate(
                invoiceNumber: invoice.invoiceNumber,
                date: invoice.dueDate,
              ),
              _priceAndStatus(
                price: invoice.amount,
                status: invoice.status,
                statusColor: invoice.statusColor,
              ),
            ],
          ).paddingAll(val: 18),
        ),
      ),
    );
  }

  Widget _buildDividerLine() {
    return Container(
      height: 24,
      margin: const EdgeInsets.only(left: 36, top: 4, bottom: 4),
      child: Row(
        children: [
          Container(
            width: 2.5,
            height: 24,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.primary.withAlpha(100),
                  AppColors.primary.withAlpha(30),
                ],
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _projectPrice({
  required double price,
  required bool isExpanded,
  required VoidCallback onTap,
  required bool hasInvoices,
}) =>
    Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text('\$${price.toStringAsFixed(2)}',
            style: const TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18)),
        if (hasInvoices)
          Expanded(
            child: IconButton(
              onPressed: onTap,
              icon: AnimatedRotation(
                turns: isExpanded ? 0.5 : 0,
                duration: const Duration(milliseconds: 350),
                child: const Icon(
                  Icons.arrow_drop_down_rounded,
                  color: AppColors.white,
                  size: 28,
                ),
              ),
            ),
          ),
      ],
    );

Widget _projectNameAndDetails({
  required String projectName,
  required IconData icon,
  required Color iconColor,
  required List<StatusDataModel> statusList,
}) =>
    Row(
      children: [
        commonIcon(icon: icon, size: 28, color: iconColor),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                projectName,
                style: const TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                children: statusList
                    .map((statusData) => _statusText(
                          status: statusData.status,
                          color: statusData.color,
                        ))
                    .toList(),
              )
            ],
          ),
        )
      ],
    );

Widget _dotIcon({
  required Color color,
}) =>
    Container(
      height: 8,
      width: 8,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withAlpha(100),
            blurRadius: 4,
            spreadRadius: 1,
          ),
        ],
      ),
    );

Widget _statusText({
  required String status,
  required Color color,
}) =>
    Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _dotIcon(color: color),
        const SizedBox(width: 6),
        Text(
          status,
          style: TextStyle(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w400,
              fontSize: 12),
        ),
      ],
    );

Widget _invoiceNumberAndDate({
  required String invoiceNumber,
  required String date,
}) =>
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          invoiceNumber,
          style: const TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          date,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w400,
            fontSize: 12,
          ),
        ),
      ],
    );

Widget _priceAndStatus({
  required double price,
  required String status,
  required Color statusColor,
}) =>
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '\$${price.toStringAsFixed(2)}',
          style: const TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 6),
        Expanded(
          child: statusLabel(
            status: status,
            statusColor: statusColor,
          ),
        ),
      ],
    );

Widget statusLabel({
  required String status,
  required Color statusColor,
}) =>
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: statusColor.withAlpha(60),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: statusColor.withAlpha(100),
          width: 0.8,
        ),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          color: statusColor,
          fontWeight: FontWeight.bold,
          fontSize: 11,
          letterSpacing: 0.4,
        ),
      ),
    );
