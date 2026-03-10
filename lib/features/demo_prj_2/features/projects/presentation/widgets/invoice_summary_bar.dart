import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_demo/features/demo_prj_2/config/colors.dart';

class InvoiceSummaryBar extends StatelessWidget {
  final int unpaid;
  final int paid;
  final int overdue;
  final int draft;

  const InvoiceSummaryBar({
    super.key,
    required this.unpaid,
    required this.paid,
    required this.overdue,
    required this.draft,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.surfaceDark.withAlpha(220),
                AppColors.surface.withAlpha(180),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.white.withAlpha(20),
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _SummaryItem(
                  label: "Unpaid",
                  value: "$unpaid",
                  color: AppColors.statusPending),
              _VerticalDivider(),
              _SummaryItem(
                  label: "Paid",
                  value: "$paid",
                  color: AppColors.statusSuccess),
              _VerticalDivider(),
              _SummaryItem(
                  label: "Overdue",
                  value: "$overdue",
                  color: AppColors.statusError),
              _VerticalDivider(),
              _SummaryItem(
                  label: "Draft",
                  value: "$draft",
                  color: AppColors.textDisabled),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _SummaryItem({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 32,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.white.withAlpha(0),
            AppColors.white.withAlpha(40),
            AppColors.white.withAlpha(0),
          ],
        ),
      ),
    );
  }
}

