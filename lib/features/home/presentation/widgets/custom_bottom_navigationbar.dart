import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/presentation/providers/providers.dart';
import 'package:app_vcr/features/home/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomBottomNavigationbar extends ConsumerWidget {
  final List<HomeItem> items;
  final int currentIndex;
  final Function(WidgetRef, int) onDestinationSelected;
  const CustomBottomNavigationbar({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onDestinationSelected,
  });

  void onItemTapped(BuildContext context, int index, WidgetRef ref) {
    if (index >= 0 && index < items.length) {
      onDestinationSelected(ref, index);
    }
    switch (index) {
      case 1:
        ref.read(coursePurchasedProvider.notifier).getPurchasedCourses();
        break;
      default:
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return BottomNavigationBar(
      backgroundColor: ColorsCustom.darkColor2,
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex,
      selectedLabelStyle: const TextStyle(fontSize: 0),
      unselectedLabelStyle: const TextStyle(fontSize: 0),
      onTap: (value) => onItemTapped(context, value, ref),
      elevation: 0,
      items: items.map((item) {
        return BottomNavigationBarItem(
          icon: Icon(
            item.iconData,
            color: Colors.white,
          ),
          activeIcon: Icon(
            item.iconData,
            color: ColorsCustom.colorPromolider,
          ),
          label: item.name,
        );
      }).toList(),
    );
  }
}
