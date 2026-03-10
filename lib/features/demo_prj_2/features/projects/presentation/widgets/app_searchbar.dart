import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_demo/features/demo_prj_2/config/colors.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AppSearchbar extends HookConsumerWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? initialValue;
  final Function(String)? onSearchChanged;
  final Function(String)? onSearchSubmitted;
  final Duration debounceDuration;
  final List<String>? customPlaceholders;
  final Duration animationInterval;
  final bool enabled;

  const AppSearchbar({
    super.key,
    this.controller,
    this.focusNode,
    this.initialValue,
    this.onSearchChanged,
    this.onSearchSubmitted,
    this.debounceDuration = const Duration(milliseconds: 500),
    this.customPlaceholders,
    this.animationInterval = const Duration(seconds: 3),
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final internalController = useTextEditingController(text: initialValue);
    final internalFocusNode = useFocusNode();
    final currentIndex = useState(0);
    final isFocused = useState(false);
    final textValue = useState(initialValue ?? '');
    final debounceTimer = useRef<Timer?>(null);

    final effectiveController = controller ?? internalController;
    final effectiveFocusNode = focusNode ?? internalFocusNode;

    final placeholderItems = useMemoized(
      () =>
          customPlaceholders ??
          [
            'invoices',
            'projects',
            'clients',
            'amounts',
          ],
      [customPlaceholders],
    );

    // Handle focus changes
    useEffect(() {
      void onFocusChange() {
        isFocused.value = effectiveFocusNode.hasFocus;
      }

      effectiveFocusNode.addListener(onFocusChange);
      return () => effectiveFocusNode.removeListener(onFocusChange);
    }, [effectiveFocusNode]);

    // Handle debounced
    void handleSearchChange(String value) {
      textValue.value = value;
      debounceTimer.value?.cancel();
      debounceTimer.value = Timer(debounceDuration, () {
        onSearchChanged?.call(value);
      });
    }

    useEffect(() {
      return () {
        debounceTimer.value?.cancel();
      };
    }, []);

    // Handle periodic animation
    useEffect(() {
      final timer =
          Stream.periodic(animationInterval, (count) => count).listen((_) {
        if (!isFocused.value && textValue.value.isEmpty) {
          currentIndex.value =
              (currentIndex.value + 1) % placeholderItems.length;
        }
      });

      return timer.cancel;
    }, [isFocused.value, textValue.value, animationInterval]);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
      height: 54,
      width: double.infinity,
      decoration: BoxDecoration(
        color: isFocused.value
            ? AppColors.surfaceDark.withAlpha(240)
            : AppColors.surfaceDark.withAlpha(180),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isFocused.value
              ? AppColors.primary.withAlpha(150)
              : AppColors.white.withAlpha(20),
          width: 1.5,
        ),
        boxShadow: isFocused.value
            ? [
                BoxShadow(
                  color: AppColors.primary.withAlpha(50),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ]
            : [
                BoxShadow(
                  color: Colors.black.withAlpha(40),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Stack(
        children: [
          TextField(
            controller: effectiveController,
            focusNode: effectiveFocusNode,
            enabled: enabled,
            style: const TextStyle(color: AppColors.white, fontSize: 15),
            cursorColor: AppColors.primary,
            decoration: InputDecoration(
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.search_rounded,
                color: isFocused.value ? AppColors.primary : AppColors.textSecondary,
                size: 20,
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
            onChanged: handleSearchChange,
            onSubmitted: (value) {
              onSearchSubmitted?.call(value);
            },
          ),
          if (textValue.value.isEmpty && !isFocused.value)
            Positioned(
              left: 48,
              top: 0,
              bottom: 0,
              right: 16,
              child: IgnorePointer(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Search ',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 15,
                        ),
                      ),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 400),
                        switchInCurve: Curves.easeOutCubic,
                        switchOutCurve: Curves.easeInCubic,
                        transitionBuilder: (Widget child, Animation<double> animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0.15, 0.0),
                                end: Offset.zero,
                              ).animate(animation),
                              child: child,
                            ),
                          );
                        },
                        child: Text(
                          '${placeholderItems[currentIndex.value]}...',
                          key: ValueKey<int>(currentIndex.value),
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
