import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/dashboard/presentation/providers/preferences_provider.dart';
import 'package:app_vcr/features/home/presentation/providers/app_bar_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CategoriesGridScreen extends ConsumerWidget {
  const CategoriesGridScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(preferencesProvider);

    if (state.isLoadingCategories || state.isLoadingPreferences) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorMessage.isNotEmpty) {
      return Center(child: Text(state.errorMessage));
    }

    return WillPopScope(
      onWillPop: () async {
        _goBranch(ref);
        return true;
      },
      child: GridView.builder(
        padding: const EdgeInsets.all(8.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Dos columnas
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1,
        ),
        itemCount: state.categoryList.length,
        itemBuilder: (context, index) {
          final category = state.categoryList[index];
          final iconData = getIconData(category.icon);

          return Card(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FaIcon(iconData,
                    size: 40,
                    color: ref
                            .read(preferencesProvider.notifier)
                            .isCategoryInPreferences(category.id)
                        ? ColorsCustom.colorPromolider
                        : Colors.grey[500]),
                const SizedBox(height: 8),
                Text(
                  category.name,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w500),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _goBranch(WidgetRef ref) {
    ref.read(appBarProvider.notifier).update((state) => "Inicio");
  }

  IconData getIconData(String iconName) {
    switch (iconName) {
      case 'fas fa-pencil-ruler':
        return FontAwesomeIcons.pencilRuler;
      case 'fas fa-briefcase':
        return FontAwesomeIcons.briefcase;
      case 'fas fa-child':
        return FontAwesomeIcons.child;
      case 'fas fa-code':
        return FontAwesomeIcons.code;
      case 'fas fa-mail-bulk':
        return FontAwesomeIcons.mailBulk;
      case 'fas fa-spa':
        return FontAwesomeIcons.spa;
      case 'fas fa-heartbeat':
        return FontAwesomeIcons.heartbeat;
      case 'fas fa-user-graduate':
        return FontAwesomeIcons.userGraduate;
      case 'fas fa-mobile-alt':
        return FontAwesomeIcons.mobileAlt;
      case 'fas fa-file-code':
        return FontAwesomeIcons.fileCode;
      case 'fas fa-gamepad':
        return FontAwesomeIcons.gamepad;
      case 'fas fa-piggy-bank':
        return FontAwesomeIcons.piggyBank;
      case 'fas fa-broadcast-tower':
        return FontAwesomeIcons.broadcastTower;
      case 'fas fa-sitemap':
        return FontAwesomeIcons.sitemap;
      case 'fas fa-chart-line':
        return FontAwesomeIcons.chartLine;
      case 'fas fa-balance-scale-left':
        return FontAwesomeIcons.balanceScaleLeft;
      case 'fas fa-street-view':
        return FontAwesomeIcons.streetView;
      case 'fas fa-chalkboard-teacher':
        return FontAwesomeIcons.chalkboardTeacher;
      case 'fas fa-laptop-code':
        return FontAwesomeIcons.laptopCode;

      default:
        return FontAwesomeIcons.questionCircle;
    }
  }
}
