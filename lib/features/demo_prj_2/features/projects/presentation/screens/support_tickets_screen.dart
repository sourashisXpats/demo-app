import 'package:flutter/material.dart';
import 'package:flutter_demo/extensions/padding_extension.dart';
import 'package:flutter_demo/features/demo_prj_2/config/colors.dart';
import 'package:flutter_demo/features/demo_prj_2/config/animations.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../widgets/demo_app_bar.dart';
import '../widgets/filter_button.dart';
import '../widgets/need_help_widget.dart';
import '../widgets/new_support_ticket_button.dart';
import '../widgets/support_stats_row.dart';
import '../widgets/support_ticket_status_list_tile.dart';

class SupportTicketsScreen extends StatefulHookConsumerWidget {
  const SupportTicketsScreen({super.key});

  @override
  ConsumerState<SupportTicketsScreen> createState() => _SupportTicketsScreenState();
}

class _SupportTicketsScreenState extends ConsumerState<SupportTicketsScreen> {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      // --- app bar ---
      appBar: DemoAppBar(
        title: 'Support Tickets',
        showSearch: true,
        onSearchTap: () {},
      ),

      // --- body ---
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // add new support ticket
            addNewSupportTicketButton(context, onTap: () {
              debugPrint("add new support ticket tapped");
              context.push('/create_support_ticket');
            }).fadeInDown(),
            const SizedBox(height: 24),

            // stats row
            const SupportStatsRow(open: 8, resolved: 24, critical: 2).animate(
                effects: AppAnimations.scaleFadeIn(offset: const Duration(milliseconds: 80))),
            const SizedBox(height: 28),

            // recent tickets header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 3,
                      height: 18,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.primary,
                            AppColors.primaryLight,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'RECENT TICKETS',
                      style: textTheme.labelLarge?.copyWith(
                        color: AppColors.textSecondary,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                filterTextButton(onTap: () {}),
              ],
            ).slideInLeft(offset: const Duration(milliseconds: 120)),

            const SizedBox(height: 16),

            // list
            ListView.separated(
                itemCount: 10,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                separatorBuilder: (context, i) => const SizedBox(height: 12),
                itemBuilder: (context, i) {
                  return supportTicketListTile(context).animate(
                    effects: AppAnimations.slideInLeft(
                      offset: Duration(milliseconds: 160 + 60 * i),
                    ),
                  );
                }),

            const SizedBox(height: 32),
            // --- help ---
            needHelpWidget(
              onTap: () {
                debugPrint('help tapped');
              },
            ).slideInUp(),
            const SizedBox(height: 24),
          ],
        ).paddingAll(val: 20),
      ),
    );
  }
}
