import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_demo/features/demo_prj_2/config/colors.dart';
import 'package:flutter_demo/features/animations/tap_animations/bouncy_tap_animation.dart';
import 'package:flutter_demo/extensions/padding_extension.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/presentation/widgets/search_button.dart';

/// A unified AppBar for the demo_prj_2 feature.
///
/// Variants:
///  - Simple title bar (e.g. Projects, Support Tickets):
///      [DemoAppBar(title: 'Projects', showSearch: true, showAvatar: true, avatarUrl: '...')]
///
///  - Invoice bar with avatar leading, title+subtitle, and a plus-action button:
///      [DemoAppBar.invoice(title: 'Project Invoices', subtitle: 'Total: $x', avatarUrl: '...', onPlusTap: ...)]
class DemoAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? subtitle;

  /// Shows the avatar as a leading widget (invoice style).
  final bool avatarLeading;
  final String? avatarUrl;

  /// Shows the search button in actions.
  final bool showSearch;

  /// Shows the avatar in actions (projects style).
  final bool showAvatarAction;

  final VoidCallback? onSearchTap;
  final VoidCallback? onPlusTap;

  const DemoAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.avatarLeading = false,
    this.avatarUrl,
    this.showSearch = false,
    this.showAvatarAction = false,
    this.onSearchTap,
    this.onPlusTap,
  });

  /// Convenience constructor for the invoice-style appbar.
  const DemoAppBar.invoice({
    super.key,
    required this.title,
    required this.subtitle,
    required this.avatarUrl,
    required VoidCallback this.onPlusTap,
    this.onSearchTap,
  })  : avatarLeading = true,
        showSearch = false,
        showAvatarAction = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return PreferredSize(
      preferredSize: preferredSize,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          border: Border(
            bottom: BorderSide(
              color: AppColors.white.withAlpha(15),
              width: 1,
            ),
          ),
        ),
        child: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          toolbarHeight: kToolbarHeight + 8,
          actionsPadding: const EdgeInsets.only(right: 4),
          leading: avatarLeading && avatarUrl != null
              ? Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: _avatarLeadingWidget(avatarUrl!),
                )
              : null,
          leadingWidth: avatarLeading ? 72 : null,
          title: avatarLeading
              ? _invoiceTitleColumn(context, textTheme)
              : Text(
                  title,
                  style: textTheme.headlineMedium?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.3,
                  ),
                ),
          actions: _buildActions(),
        ),
      ),
    );
  }

  Widget _avatarLeadingWidget(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(23),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          height: 46,
          width: 46,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.surfaceDark.withAlpha(180),
            border: Border.all(
              color: AppColors.white.withAlpha(30),
              width: 1,
            ),
          ),
          child: ClipOval(
            child: Image.network(
              url,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Icon(
                Icons.person_rounded,
                color: AppColors.textSecondary,
                size: 28,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _invoiceTitleColumn(BuildContext context, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.headlineMedium?.copyWith(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        if (subtitle != null)
          Text(
            subtitle!,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w400,
            ),
          ),
      ],
    );
  }

  List<Widget> _buildActions() {
    final actions = <Widget>[];

    if (showSearch) {
      actions.add(searchButton(onTap: onSearchTap ?? () {}));
    }

    if (showAvatarAction && avatarUrl != null) {
      actions.add(avatar(url: avatarUrl!));
    }

    if (onPlusTap != null) {
      actions.add(_plusButton(onTap: onPlusTap!));
    }

    return actions;
  }

  Widget _plusButton({required VoidCallback onTap}) {
    return BouncyTapAnimation(
      onTap: onTap,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.primary.withAlpha(200)],
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.white.withAlpha(40), width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withAlpha(100),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(Icons.add_rounded, color: AppColors.white, size: 22),
      ).paddingOnlyRight(val: 16),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 8);
}

