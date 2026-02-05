import 'package:flutter_demo/features/api/presentation/screens/api_screen.dart';
import 'package:flutter_demo/features/calling/presentation/screens/calling_screen.dart';
import 'package:flutter_demo/features/demo/home_screen.dart';
import 'package:flutter_demo/features/demo/slider_screen.dart';
import 'package:flutter_demo/features/fav/fav_screen.dart';
import 'package:flutter_demo/features/future/future_screen.dart';
import 'package:flutter_demo/features/rive/presentation/screens/rive_animation_screen.dart';
import 'package:flutter_demo/features/riverpod_adv/features/movies/presentation/screens/movies_screen.dart';
import 'package:flutter_demo/features/riverpod_adv/riv_tutorial_screen.dart';
import 'package:flutter_demo/features/services/background_foreground/services_screen.dart';
import 'package:flutter_demo/features/streams/stream_screen.dart';
import 'package:flutter_demo/features/todo/todo_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final routerProvider = Provider((ref) {
  return GoRouter(routes: [
    GoRoute(path: '/',builder: (context, state) => const MyHomePage()),
    GoRoute(path: '/slider',builder: (context, state) => const SliderScreen()),
    GoRoute(path: "/todo", builder: (context, state) => const TodoScreen()),
    GoRoute(path: "/fav", builder: (context, state) => const FavScreen()),
    GoRoute(path: "/futures", builder: (context, state) => const FutureScreen()),
    GoRoute(path: "/streams", builder: (context, state) => const StreamScreen()),
    GoRoute(path: "/api", builder: (context, state) => const ApiScreen()),
    GoRoute(path: "/family_provider", builder: (context, state) => const RivTutorialScreen()),
    GoRoute(path: "/movies", builder: (context, state) => const MoviesScreen()),
    GoRoute(path: "/services", builder: (context, state) => const ServicesScreen()),
    GoRoute(path: "/rive", builder: (context, state) => const RiveAnimationScreen()),
    GoRoute(path: "/calling", builder: (context, state) => const CallingScreen()),
  ]);
});