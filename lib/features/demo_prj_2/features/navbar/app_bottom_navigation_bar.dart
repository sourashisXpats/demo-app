import 'package:flutter/material.dart';
import 'package:flutter_demo/features/demo_prj_2/config/colors.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/presentation/screens/project_invoice_screen.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/presentation/screens/projects_screen.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/presentation/screens/support_tickets_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ---------------------------------------------------------------------------
// Nav items definition
// ---------------------------------------------------------------------------

class NavBarItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const NavBarItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}

const _navItems = [
  NavBarItem(
    icon: Icons.folder_outlined,
    activeIcon: Icons.folder,
    label: 'Projects',
  ),
  NavBarItem(
    icon: Icons.receipt_long_outlined,
    activeIcon: Icons.receipt_long,
    label: 'Invoices',
  ),
  NavBarItem(
    icon: Icons.support_agent_outlined,
    activeIcon: Icons.support_agent,
    label: 'Support',
  ),
];

const _screens = [
  ProjectsScreen(),
  ProjectInvoiceScreen(),
  SupportTicketsScreen(),
];

// ---------------------------------------------------------------------------
// Providers
// ---------------------------------------------------------------------------

final selectedNavIndexProvider = StateProvider<int>((ref) => 0);

// ---------------------------------------------------------------------------
// MainScreen — shell that owns the IndexedStack + nav bar
// ---------------------------------------------------------------------------

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(selectedNavIndexProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: const _AppBottomNavBar(),
    );
  }
}

// ---------------------------------------------------------------------------
// _AppBottomNavBar — stateless, reads/writes selectedNavIndexProvider
// ---------------------------------------------------------------------------

class _AppBottomNavBar extends ConsumerWidget {
  const _AppBottomNavBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(selectedNavIndexProvider);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        border: Border(
          top: BorderSide(
            color: AppColors.divider,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_navItems.length, (index) {
              final item = _navItems[index];
              final isActive = index == selectedIndex;

              return Expanded(
                child: InkWell(
                  onTap: () {
                    ref
                        .read(selectedNavIndexProvider.notifier)
                        .state = index;
                  },
                  splashColor: AppColors.primary.withValues(alpha: 0.15),
                  highlightColor: Colors.transparent,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        isActive ? item.activeIcon : item.icon,
                        color: isActive
                            ? AppColors.primary
                            : AppColors.textDisabled,
                        size: 24,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: isActive
                              ? FontWeight.w600
                              : FontWeight.w400,
                          color: isActive
                              ? AppColors.primary
                              : AppColors.textDisabled,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// AnimatedBottomNavigationBar — kept for later custom animation work
// ---------------------------------------------------------------------------

class AnimatedBottomNavigationBar extends ConsumerStatefulWidget {
  final List<Widget> navbarItems;

  const AnimatedBottomNavigationBar({super.key, required this.navbarItems});

  @override
  ConsumerState<AnimatedBottomNavigationBar> createState() =>
      _AnimatedBottomNavigationBarState();
}

class _AnimatedBottomNavigationBarState
    extends ConsumerState<AnimatedBottomNavigationBar> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement animated / glowy custom nav bar
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: widget.navbarItems,
      ),
    );
  }
}

