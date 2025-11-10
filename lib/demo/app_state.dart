import 'package:riverpod/riverpod.dart';

final sliderProvider = StateProvider<AppState>((ref) {
  return AppState(slider: 0.5, showPass: false);
});

class AppState {
  final double slider;
  final bool showPass;

  AppState({
    required this.slider,
    required this.showPass,
  });

  AppState copyWith({
    double? slider,
    bool? showPass,
  }) {
    return AppState(
        slider: slider ?? this.slider, showPass: showPass ?? this.showPass);
  }
}
