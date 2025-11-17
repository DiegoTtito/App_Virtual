import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/config/helper/logout.dart';
import 'package:app_vcr/features/auth/presentation/providers/auth_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/providers.dart';
import 'package:app_vcr/features/dashboard/presentation/providers/providers.dart';
import 'package:app_vcr/features/home/presentation/screens/screens.dart';
import 'package:app_vcr/features/user/domain/entities/user_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DrawerWidget extends ConsumerWidget {
  final List<HomeItem> items;
  final Function(WidgetRef, int) onDestinationSelected;
  final int currentIndex;
  const DrawerWidget({
    super.key,
    required this.items,
    required this.onDestinationSelected,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasNotch = MediaQuery.of(context).viewPadding.top > 30;
    final user = ref.watch(authProvider).user!;

    return Drawer(
      child: Material(
        color: ColorsCustom.skyBlue,
        child: Padding(
          padding: EdgeInsets.only(top: hasNotch ? 15 : 25),
          child: Column(
            children: [
              _HeaderDrawer(user: user),
              const Divider(),
              ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];

                  return GestureDetector(
                    //Al seleccionar algo del drawer, este se cerrará automaticamente
                    onTap: () {
                      Navigator.pop(context);
                      onItemTapped(context, index, ref);
                    },
                    child: ListTile(
                      title: Text(
                        item.name,
                        style: TextStyle(
                          color: index == currentIndex
                              ? ColorsCustom.colorPromolider
                              : Colors.black,
                        ),
                      ),
                      leading: Icon(
                        item.iconData,
                        color: index == currentIndex
                            ? ColorsCustom.colorPromolider
                            : Colors.black,
                      ),
                    ),
                  );
                },
              ),
              const Divider(),
              const Spacer(),
              ListTile(
                onTap: () {
                  ref.read(authProvider.notifier).logoutUser();
                  logout(ref);
                },
                title: const Text("Cerrar Sesión"),
                leading: const Icon(Icons.logout),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onItemTapped(BuildContext context, int index, WidgetRef ref) {
    onDestinationSelected(ref, index);
    //final certificates = ref.watch(courseCertificateProvider);
    final courses = ref.watch(coursePurchasedProvider);

    switch (index) {
      case 1:
        ref.read(coursePurchasedProvider.notifier).getPurchasedCourses();

        break;
      case 2:
        ref.read(courseRelatedProvider.notifier).getRelatedCourses();
        ref.read(courseReleasedProvider.notifier).getReleasedCourses();
        break;
      case 3:
        ref.read(coursePurchasedProvider.notifier).getPurchasedCourses();
      case 4:
        ref.read(coursePurchasedProvider.notifier).getPurchasedCourses();

        for (var course in courses.coursesPurchased!) {
          ref
              .read(courseCertificateProvider.notifier)
              .getCertificateCourse(course.id.toString());
        }

      default:
    }
  }
}

class _HeaderDrawer extends StatelessWidget {
  const _HeaderDrawer({
    required this.user,
  });

  final UserEntity user;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Image.network(
            user.photo,
            height: 60,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) {
                return child;
              }
              return const SizedBox(
                height: 60,
                child: Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.black,
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Text(
          user.name,
          style: subtitleHomeStyle().copyWith(color: Colors.black87),
        ),
        const SizedBox(height: 5),
        Text(
          user.email,
          style: subtitleHomeStyle().copyWith(color: Colors.black87),
        ),
        const SizedBox(height: 5),
      ],
    );
  }
}
