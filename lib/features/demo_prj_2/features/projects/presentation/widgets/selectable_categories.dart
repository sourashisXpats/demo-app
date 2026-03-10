import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:flutter_demo/extensions/padding_extension.dart';
import 'package:flutter_demo/features/animations/tap_animations/bouncy_tap_animation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_demo/features/demo_prj_2/config/colors.dart';

final selectedCategoryProvider = StateProvider.autoDispose<int>((ref) => 0);

class SelectableCategories extends ConsumerStatefulWidget {
  final List<String> categories;

  const SelectableCategories({super.key, required this.categories});

  @override
  ConsumerState<SelectableCategories> createState() =>
      _SelectableCategoriesState();
}

class _SelectableCategoriesState extends ConsumerState<SelectableCategories> {
  @override
  Widget build(BuildContext context) {
    final selectedIndex = ref.watch(selectedCategoryProvider);

    return SizedBox(
      height: 48,
      child: ListView.separated(
          itemCount: widget.categories.length,
          scrollDirection: Axis.horizontal,
          separatorBuilder: (context, i) => const SizedBox(width: 12),
          shrinkWrap: true,
          itemBuilder: (context, i) {
            return _categories(
                category: widget.categories[i],
                isSelected: i == selectedIndex,
                onTap: () {
                  ref.read(selectedCategoryProvider.notifier).state = i;
                });
          }),
    );
  }
}

Widget _categories({
  required String category,
  required bool isSelected,
  required VoidCallback onTap,
}) =>
    BouncyTapAnimation(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            height: 48,
            decoration: BoxDecoration(
              gradient: isSelected
                  ? LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.primary.withAlpha(255),
                        AppColors.primary.withAlpha(220),
                      ],
                    )
                  : null,
              color: !isSelected ? AppColors.surfaceDark.withAlpha(180) : null,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: isSelected
                    ? AppColors.white.withAlpha(40)
                    : AppColors.white.withAlpha(20),
                width: 1.5,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: AppColors.primary.withAlpha(100),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                        spreadRadius: 1,
                      ),
                      BoxShadow(
                        color: AppColors.primary.withAlpha(40),
                        blurRadius: 8,
                        offset: const Offset(-2, -2),
                      ),
                    ]
                  : [
                      BoxShadow(
                        color: Colors.black.withAlpha(30),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
            ),
            child: Center(
              child: AnimatedScale(
                scale: isSelected ? 1.05 : 1.0,
                duration: const Duration(milliseconds: 250),
                child: Text(
                  category,
                  style: TextStyle(
                    color: isSelected ? AppColors.white : AppColors.textSecondary,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    fontSize: isSelected ? 15 : 14,
                    letterSpacing: 0.3,
                  ),
                ).paddingSymmetricXY(horizontal: 20, vertical: 8),
              ),
            ),
          ),
        ),
      ),
    );
