import 'package:flutter_demo/extensions/padding_extension.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_demo/features/demo_prj_2/config/colors.dart';
import 'package:flutter_demo/features/demo_prj_2/config/animations.dart';

import '../widgets/demo_app_bar.dart';
import '../widgets/greeting_section.dart';
import '../widgets/project_folder_list_tile.dart';
import '../widgets/project_folders_header.dart';
import '../widgets/selectable_categories.dart';
import '../widgets/total_amount_card.dart';
import '../viewmodels/projects_provider.dart';


class ProjectsScreen extends ConsumerStatefulWidget {
  const ProjectsScreen({super.key});

  @override
  ConsumerState<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends ConsumerState<ProjectsScreen> {

  // --- variables ---
  late final _listOfCategories = <String>[
    "All Projects",
    "Pending",
    "Paid",
    "In Progress",
    "Completed",
    "Cancelled"
  ];

  void toggleProjectExpansion(int i) {
    final current = ref.read(expandedProjectsProvider);
    ref.read(expandedProjectsProvider.notifier).state = {
      ...current,
      i: !(current[i] ?? false),
    };
  }

  @override
  Widget build(BuildContext context) {
    final expandedMap = ref.watch(expandedProjectsProvider);
    final projectsAsync = ref.watch(projectsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,

      // --- app bar ---
      appBar: DemoAppBar(
        title: 'Projects',
        showSearch: true,
        showAvatarAction: true,
        avatarUrl: "https://picsum.photos/200",
        onSearchTap: () {},
      ),

      // --- body ---
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // greeting
            const GreetingSection(
              greeting: "Good morning, Alex 👋",
              subtext: "Here's your overview",
            ).fadeInDown(),
            const SizedBox(height: 20),

            // amount card
            totalAmountCard(
                  total: 4500,
                  totalPaid: 1250,
                  totalActiveProjects: 10,
                )
                .animate(
                    effects: AppAnimations.scaleFadeIn(
                        offset: const Duration(milliseconds: 80))),

            const SizedBox(height: 32),

            // categories
            SelectableCategories(categories: _listOfCategories)
                .slideInLeft(offset: const Duration(milliseconds: 120)),
            const SizedBox(height: 36),

            // project folders
            projectFolderHeader(context)
                .slideInLeft(offset: const Duration(milliseconds: 160)),
            const SizedBox(height: 20),

            projectsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Center(child: Text(err.toString())),
              data: (projects) => ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, i) {
                  final project = projects[i % projects.length];
                  return ProjectFolderListtile(
                    project: project,
                    isExpanded: expandedMap[i] ?? false,
                    onToggleExpand: () => toggleProjectExpansion(i),
                    onTap: () => context.push('/project_invoice'),
                  ).animate(
                    effects: AppAnimations.slideInLeft(
                      offset: Duration(milliseconds: 200 + 70 * i),
                    ),
                  );
                },
                separatorBuilder: (context, i) => const SizedBox(height: 18),
                itemCount: projects.length,
              ),
            ),
            const SizedBox(height: 24),
          ],
        ).paddingAll(val: 20),
      ),
    );
  }
}
