import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/presentation/providers/course_purchased_provider.dart';
import 'package:app_vcr/features/home/presentation/providers/providers.dart';
import 'package:app_vcr/features/home/presentation/screens/home_screen.dart';
import 'package:app_vcr/features/ranking/presentation/providers/ranking_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ScaffoldWithNestedNavigation extends ConsumerWidget {
  const ScaffoldWithNestedNavigation({
    Key? key,
    required this.navigationShell,
  }) : super(
            key: key ?? const ValueKey<String>('ScaffoldWithNestedNavigation'));
  final StatefulNavigationShell navigationShell;

  void _goBranch(WidgetRef ref, int index) {
    navigationShell.goBranch(
      index,
      initialLocation: true,
    );

    if (items[index].name == "Clasificación") {
      ref.read(coursePurchasedProvider.notifier).getPurchasedCourses();
      ref.read(rankingProvider.notifier).getRanking("-1");
    }

    ref.read(appBarProvider.notifier).update((state) => items[index].name);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return HomeScreen(
      body: navigationShell,
      selectedIndex: navigationShell.currentIndex,
      onDestinationSelected: _goBranch,
    );
  }
}
