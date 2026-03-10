import 'dart:developer';

import 'package:flutter_demo/extensions/padding_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_demo/features/demo_prj_2/config/colors.dart';
import 'package:flutter_demo/features/demo_prj_2/config/animations.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../widgets/app_searchbar.dart';
import '../widgets/demo_app_bar.dart';
import '../widgets/invoice_summary_bar.dart';
import '../widgets/project_invoice_list_tile.dart';
import '../widgets/selectable_categories.dart';

class ProjectInvoiceScreen extends StatefulHookConsumerWidget {
  const ProjectInvoiceScreen({super.key});

  @override
  ConsumerState<ProjectInvoiceScreen> createState() =>
      _ProjectInvoiceScreenState();
}

final List<String> _listOfCategories = [
  'All',
  'Unpaid',
  'Paid',
  'Overdue',
  'Draft',
];

final List<String> _listOfSearchPlaceholders = [
  'invoices',
  'projects',
  'clients',
  'amounts',
];

class _ProjectInvoiceScreenState extends ConsumerState<ProjectInvoiceScreen> {
  @override
  Widget build(BuildContext context) {
    final searchController = useTextEditingController();
    final searchFocusNode = useFocusNode();

    void handleSearchChanged(String query) {
      log('Search query (debounced): $query');
    }

    void handleSearchSubmitted(String query) {
      log('Search submitted: $query');
    }

    return Scaffold(
        backgroundColor: AppColors.background,
        appBar: DemoAppBar.invoice(
          title: 'Project Invoices',
          subtitle: 'Total: \$12,345.67',
          avatarUrl: "https://randomuser.me/api/portraits/men/75.jpg",
          onPlusTap: () {
            log('Plus button tapped');
          },
        ),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Search Bar ---
              AppSearchbar(
                controller: searchController,
                focusNode: searchFocusNode,
                onSearchChanged: handleSearchChanged,
                onSearchSubmitted: handleSearchSubmitted,
                debounceDuration: const Duration(milliseconds: 400),
                animationInterval: const Duration(seconds: 3),
                customPlaceholders: _listOfSearchPlaceholders,
                enabled: true,
              ).fadeInDown(),
              const SizedBox(height: 20),

              // --- Invoice summary stats ---
              const InvoiceSummaryBar(
                unpaid: 3,
                paid: 7,
                overdue: 1,
                draft: 2,
              ).animate(effects: AppAnimations.scaleFadeIn(offset: const Duration(milliseconds: 60))),
              const SizedBox(height: 20),

              // --- Categories ---
              SelectableCategories(categories: _listOfCategories)
                  .slideInLeft(offset: const Duration(milliseconds: 100)),
              const SizedBox(height: 24),

              // --- Section label ---
              Row(
                children: [
                  Container(
                    width: 3,
                    height: 16,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [AppColors.primary, AppColors.primaryLight],
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'ALL INVOICES',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ).slideInLeft(offset: const Duration(milliseconds: 140)),
              const SizedBox(height: 14),

              // --- Invoice List ---
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                separatorBuilder: (context, i) => const SizedBox(height: 18),
                itemCount: 10,
                itemBuilder: (context, i) {
                  return projectInvoiceListTile(context, onTap: () {
                    context.push('/support_tickets');
                  }).animate(
                    effects: AppAnimations.slideInLeft(
                      offset: Duration(milliseconds: 180 + 60 * i),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
            ],
          ).paddingAll(val: 20),
        ));
  }
}
