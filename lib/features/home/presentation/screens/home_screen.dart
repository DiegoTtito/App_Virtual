import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/config/helper/logout.dart';
import 'package:app_vcr/features/auth/presentation/providers/providers.dart';
import 'package:app_vcr/features/courses/delegates/search_courses_delegate.dart';
import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/presentation/providers/exams/course_exams_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/providers.dart';
import 'package:app_vcr/features/courses/presentation/providers/search_course_provider.dart';
import 'package:app_vcr/features/dashboard/presentation/providers/notification_provider.dart';
import 'package:app_vcr/features/dashboard/presentation/providers/preferences_provider.dart';
import 'package:app_vcr/features/home/presentation/providers/app_bar_provider.dart';
import 'package:app_vcr/features/home/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerWidget {
  final Widget body;
  final int selectedIndex;
  final Function(WidgetRef, int) onDestinationSelected;
  const HomeScreen({
    super.key,
    required this.body,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appBar = ref.watch(appBarProvider);
    final courseExams = ref.watch(courseExamsProvider);

    return Scaffold(
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     ref.read(courseExamsProvider.notifier).getExamDaily();
      //     showDialog(
      //       context: context,
      //       builder: (BuildContext context) {
      //         return AlertDialog(
      //           title: Text(courseExams.responseExamDaily),
      //           content: Text(courseExams.responseExamDaily),
      //           actions: <Widget>[
      //             TextButton(
      //               onPressed: () {
      //                 Navigator.of(context).pop();
      //               },
      //               child: Text('Aceptar'),
      //             ),
      //           ],
      //         );
      //       },
      //     );
      //   },
      //   child: const Icon(Icons.question_mark_rounded),
      // ),
      appBar: AppBar(
        backgroundColor: ColorsCustom.darkColor2,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(appBar, style: appBarStyle()),
        /*Botón para regresar a Inicio en Mi Perfil, Notificaciones y Preferencias, 
          Se hizo con el fin de que halla una coherencia, porque al volver usando
          el botón de regreso el appbar sigue teniendo de título "Notificaciones"*/
        leading: appBar == "Notificaciones" || appBar == "Mi perfil" || appBar == "Preferencias"
          ? IconButton(
            onPressed: (){
              ref.read(appBarProvider.notifier).update((state) => "Inicio");
              context.go("/inicio");
            },
            icon: const Icon(Icons.arrow_back)
            ):null,
        actions: [
          /*Botón de notificaciones directamente en el appbar,
            solo se encuentra en el Inicio*/
          if (appBar == "Inicio")
            IconButton(
              onPressed: () async {
                ref.read(appBarProvider.notifier)
                  .update((state) => "Notificaciones");
                await ref.read(notificationsProvider.notifier).getNotifications();

                context.push("/inicio/Notificaciones");
              },
              icon: const Icon(
                Icons.notifications,
                color: Colors.white,
              )
            ),
          if (appBar == "Marketplace")
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                final searchCourses = ref.read(searchCourseProvider);
                final searchQuery = ref.read(searchCourseQueryProvider);
                showSearch<CourseRelatedEntity?>(
                  query: searchQuery,
                  context: context,
                  delegate: SearchCoursesDelegate(
                    initialCourse: searchCourses.courseRelatedEntity,
                    searchCourse: ref
                        .read(searchCourseProvider.notifier)
                        .searchCourseByQuery,
                  ),
                );
              },
            )
          else if (appBar == "Inicio")
            _buildMenuButton(ref)
        ],
      ),
      drawer: DrawerWidget(
        items: items,
        onDestinationSelected: onDestinationSelected,
        currentIndex: selectedIndex,
      ),
      body: body,
      /* bottomNavigationBar: CustomBottomNavigationbar(
        currentIndex: selectedIndex,
        items: items,
        onDestinationSelected: onDestinationSelected,
      ), */
    );
  }

  PopupMenuButton<int> _buildMenuButton(WidgetRef ref) {
    return PopupMenuButton(
      color: Colors.white,
      splashRadius: 20,
      onSelected: (value) {},
      elevation: 10,
      itemBuilder: (context) {
        return [
          PopupMenuItem(
            onTap: () {
              ref.read(appBarProvider.notifier).update((state) => "Mi perfil");
              context.push("/inicio/perfil");
            },
            value: 1,
            child: const Text(
              "Mi Perfil",
              style: TextStyle(fontSize: 15),
            ),
          ),
          /*PopupMenuItem(
            onTap: () {
              ref
                  .read(appBarProvider.notifier)
                  .update((state) => "Notificaciones");
              context.push("/inicio/notificaciones");
            },
            value: 2,
            child: const Text(
              "Notificaciones",
              style: TextStyle(fontSize: 15),
            ),
          ),*/
          PopupMenuItem(
            onTap: () async {
              // ref.read(authProvider.notifier).logoutUser();
              // logout(ref);
              context.push("/inicio/Preferencias");

              await ref.read(preferencesProvider.notifier).getCategoryList();
              await ref.read(preferencesProvider.notifier).getPreferences();

              ref
                  .read(appBarProvider.notifier)
                  .update((state) => "Preferencias");
            },
            value: 3,
            child: const Text(
              "Preferencias",
              style: TextStyle(fontSize: 15),
            ),
          ),
        ];
      },
    );
  }
}

class HomeItem {
  final String name;
  final IconData iconData;

  HomeItem({
    required this.name,
    required this.iconData,
  });
}
