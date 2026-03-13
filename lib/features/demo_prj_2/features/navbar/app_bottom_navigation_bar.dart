import 'package:flutter/material.dart';
import 'package:flutter_demo/extensions/padding_extension.dart';
import 'package:flutter_demo/features/demo_prj_2/config/colors.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/presentation/screens/project_invoice_screen.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/presentation/screens/projects_screen.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/presentation/screens/support_tickets_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../gen/assets.gen.dart';
import '../../../animations/custom/rotating_border_painter.dart';

// ---------------------------------------------------------------------------
// Nav items definition
// ---------------------------------------------------------------------------

class NavBarItem {
  final Widget icon;
  final Widget activeIcon;
  final String label;

  const NavBarItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}

final _navItems = [
  NavBarItem(
    icon: Assets.icons.folderOutline.svg(
      colorFilter: ColorFilter.mode(
        AppColors.textDisabled,
        BlendMode.srcIn,
      ),
    ),
    activeIcon: Assets.icons.folderFilled.svg(
      colorFilter: ColorFilter.mode(
        AppColors.primary,
        BlendMode.srcIn,
      ),
    ),
    label: 'Projects',
  ),
  NavBarItem(
    icon: Assets.icons.invoiceOutline.svg(
      colorFilter: ColorFilter.mode(
        AppColors.textDisabled,
        BlendMode.srcIn,
      ),
    ),
    activeIcon: Assets.icons.invoiceFilled.svg(
      colorFilter: ColorFilter.mode(
        AppColors.primary,
        BlendMode.srcIn,
      ),
    ),
    label: 'Invoices',
  ),
  NavBarItem(
    icon: Assets.icons.supportOutline.svg(
      colorFilter: ColorFilter.mode(
        AppColors.textDisabled,
        BlendMode.srcIn,
      ),
    ),
    activeIcon: Assets.icons.supportFilled.svg(
      colorFilter: ColorFilter.mode(
        AppColors.primary,
        BlendMode.srcIn,
      ),
    ),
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
      body: KeyedSubtree(
        key: ValueKey(selectedIndex),
        child: _screens[selectedIndex],
      ),
      bottomNavigationBar: const _AppBottomNavBar(),
    );
  }
}

// ---------------------------------------------------------------------------
// _AppBottomNavBar — stateless, reads/writes selectedNavIndexProvider
// ---------------------------------------------------------------------------

class _AppBottomNavBar extends ConsumerStatefulWidget {
  const _AppBottomNavBar();

  @override
  ConsumerState<_AppBottomNavBar> createState() => _AppBottomNavBarState();
}

class _AppBottomNavBarState extends ConsumerState<_AppBottomNavBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _borderController;

  static const double _containerRadius = 24.0;
  static const EdgeInsets _outerPadding =
      EdgeInsets.symmetric(horizontal: 16, vertical: 12);
  static const double _strokeWidth = 1.5;

  @override
  void initState() {
    super.initState();
    _borderController =
        AnimationController(vsync: this, duration: const Duration(seconds: 3))
          ..repeat();
  }

  @override
  void dispose() {
    _borderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(selectedNavIndexProvider);

    final pill = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_containerRadius),
        color: AppColors.surfaceDark
        /*gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.surfaceLight,
            AppColors.surface,
            AppColors.surfaceDark,
          ],
        ),*/
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60,
          child: Row(
            children: List.generate(_navItems.length, (index) {
              final item = _navItems[index];
              final isActive = index == selectedIndex;

              return Expanded(
                child: _NavItem(
                  key: ValueKey(index),
                  item: item,
                  isActive: isActive,
                  onTap: () =>
                      ref.read(selectedNavIndexProvider.notifier).state = index,
                ),
              );
            }),
          ),
        ),
      ),
    );

    return Padding(
      padding: _outerPadding,
      child: AnimatedBuilder(
        animation: _borderController,
        builder: (context, child) => CustomPaint(
          foregroundPainter: RotatingBorderPainter(
            progress: _borderController.value,
            borderRadius: _containerRadius,
            strokeWidth: _strokeWidth,
            inset: 0,
            colors: [
              AppColors.surfaceDark,
              AppColors.surfaceLight,
              AppColors.primary.withValues(alpha: 0.6),
              AppColors.surfaceLight,
              AppColors.surfaceDark,
            ],
          ),
          child: child,
        ),
        child: pill,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _NavItem — single AnimationController drives ALL visuals in perfect sync
// ---------------------------------------------------------------------------

class _NavItem extends StatefulWidget {
  final NavBarItem item;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    super.key,
    required this.item,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  // All animations driven by the same controller — no desync possible
  late final Animation<double> _iconActiveFade;   // active icon fades in
  late final Animation<double> _iconScale;        // icon pops in with spring
  late final Animation<double> _labelWidth;       // label expands width
  late final Animation<double> _labelOpacity;     // label text fades in
  late final Animation<double> _bgOpacity;        // pill highlight

  static const _duration = Duration(milliseconds: 350);

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: _duration,
      value: widget.isActive ? 1.0 : 0.0,
    );
    _buildAnimations();
  }

  void _buildAnimations() {
    // Icon crossfade: active icon opacity 0→1, inactive icon fades out
    _iconActiveFade = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.0, 1.0, curve: Curves.easeInOut),
      reverseCurve: const Interval(0.0, 1.0, curve: Curves.easeInOut),
    );

    // Icon scale: subtle pop with micro-overshoot (0.78 → 1.05 → 1.0)
    _iconScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 0.78, end: 1.06)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 65,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.06, end: 1.0)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 35,
      ),
    ]).animate(_ctrl);

    // Label width: expands across full duration
    _labelWidth = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.0, 1.0, curve: Curves.easeOutCubic),
      reverseCurve: const Interval(0.0, 1.0, curve: Curves.easeInCubic),
    );

    // Label opacity: fades in slightly after width starts
    _labelOpacity = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.15, 1.0, curve: Curves.easeOut),
      reverseCurve: const Interval(0.0, 0.7, curve: Curves.easeIn),
    );

    // Background highlight
    _bgOpacity = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
      reverseCurve: const Interval(0.2, 1.0, curve: Curves.easeIn),
    );
  }

  @override
  void didUpdateWidget(_NavItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive != oldWidget.isActive) {
      widget.isActive ? _ctrl.forward() : _ctrl.reverse();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, _) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          decoration: BoxDecoration(
            border: Border.symmetric(
              horizontal: BorderSide(
                color: AppColors.primary.withValues(alpha: 0.4 * _bgOpacity.value),
                width: 1.5,
              ),
            ),
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                AppColors.primary.withValues(alpha: 0.35 * _bgOpacity.value),
                AppColors.primary.withValues(alpha: 0.1 * _bgOpacity.value),
                AppColors.surfaceLight.withValues(alpha: 0.5 * _bgOpacity.value)
                // Colors.transparent,
              ],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ── Icon: stack active/inactive, crossfade + scale pop ──
              Transform.scale(
                scale: _iconScale.value,
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Opacity(
                        opacity: (1.0 - _iconActiveFade.value).clamp(0.0, 1.0),
                        child: widget.item.icon,
                      ),
                      Opacity(
                        opacity: _iconActiveFade.value.clamp(0.0, 1.0),
                        child: widget.item.activeIcon,
                      ),
                    ],
                  ),
                ),
              ),

              // ── Label: width expands via Align widthFactor, text fades in ──
              ClipRect(
                child: Align(
                  alignment: Alignment.centerLeft,
                  widthFactor: _labelWidth.value,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Opacity(
                      opacity: _labelOpacity.value,
                      child: Text(
                        widget.item.label,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ).paddingVertical(val: 14),
        ),
      ),
    );
  }
}