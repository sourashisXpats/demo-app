import 'package:flutter/material.dart';
import 'package:flutter_demo/features/demo_prj_2/config/colors.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/presentation/widgets/demo_app_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedIssueProvider = StateProvider.autoDispose<String>((ref) => "");

class CreateNewSupportTicketScreen extends ConsumerStatefulWidget {
  const CreateNewSupportTicketScreen({super.key});

  @override
  ConsumerState<CreateNewSupportTicketScreen> createState() =>
      _CreateNewSupportTicketScreenState();
}

class _CreateNewSupportTicketScreenState
    extends ConsumerState<CreateNewSupportTicketScreen> {
  late final _listOfIssues = [
    "Issue 1",
    "Issue 2",
    "Issue 3",
    "Issue 4",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: DemoAppBar(title: "Create New Support Ticket"),
      body: Column(
        children: [
          DropdownButton<String>(
              items: _listOfIssues
                  .map((item) =>
                      DropdownMenuItem(child: Text(item), value: item))
                  .toList(),
              onChanged: (val) {
                ref.read(selectedIssueProvider.notifier).state = val!;
              })
        ],
      ),
    );
  }
}
