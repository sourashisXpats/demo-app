import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../config/colors.dart';

class SearchableDropdown<T> extends HookConsumerWidget {
  final List<T> items;

  const SearchableDropdown({super.key, required this.items});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final selectedItem = useState<T?>(null);
    final searchController = useTextEditingController();
    final searchFocusNode = useFocusNode();
    final searchDebounceTimer = useRef<Timer?>(null);

    return _TextField(
      controller: TextEditingController(),
      focusNode: FocusNode(),
      initialValue: '',
      debounceDuration: const Duration(),
    );
  }
}

class _TextField extends HookConsumerWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String initialValue;
  final String? placeholder;
  final bool enabled;
  final Duration debounceDuration;
  final Function(String)? onSearchChanged;
  final Function(String)? onSearchSubmitted;

  const _TextField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.initialValue,
    this.placeholder = "Select an option",
    this.enabled = true,
    this.debounceDuration = const Duration(milliseconds: 500),
    this.onSearchChanged,
    this.onSearchSubmitted,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // local variables
    final currentIndex = useState<int>(0);
    final isFocused = useState<bool>(false);
    final textValue = useState<String>("");
    final debounceTimer = useRef<Timer?>(null);

    // conditional variables
    final containerColor = isFocused.value
        ? AppColors.surfaceDark.withAlpha(240)
        : AppColors.surfaceDark.withAlpha(180);

    final containerBorder = Border.all(
        color: isFocused.value
            ? AppColors.primary.withAlpha(150)
            : AppColors.white.withAlpha(20),
        width: 1.5);

    final containerBoxShadow = isFocused.value
        ? [
            BoxShadow(
              color: AppColors.primary.withAlpha(50),
              blurRadius: 16,
              offset: const Offset(0, 4),
            )
          ]
        : [
            BoxShadow(
              color: AppColors.black.withAlpha(40),
              blurRadius: 8,
              offset: const Offset(0, 2),
            )
          ];

    // hooks
    // --- handle focus changes ---
    useEffect(() {
      void onFocusChange() => isFocused.value = focusNode.hasFocus;

      focusNode.addListener(onFocusChange);
      return () => focusNode.removeListener(onFocusChange);
    }, [focusNode]);

    // --- handle debounce ---
    void handleSearchChange(String query) {
      textValue.value = query;
      debounceTimer.value?.cancel();
      debounceTimer.value = Timer(debounceDuration, () {
        onSearchChanged?.call(query);
      });
    }

    useEffect(() => () => debounceTimer.value?.cancel(), []);

    return Container(
      height: 54,
      width: double.infinity,
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(16),
        border: containerBorder,
        boxShadow: containerBoxShadow,
      ),
      child: Stack(
        children: [
          TextField(
            controller: controller,
            focusNode: focusNode,
            enabled: enabled,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 15,
            ),
            cursorColor: AppColors.primary,
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
            onChanged: handleSearchChange,
            onSubmitted: (value) {
              onSearchSubmitted?.call(value);
            },
          )
        ],
      ),
    );
  }
}
