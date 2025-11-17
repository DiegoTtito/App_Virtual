import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/presentation/views/course_temary_view.dart';
import 'package:app_vcr/features/courses/presentation/views/exams/exam_course_view.dart';
import 'package:app_vcr/features/courses/presentation/views/exams/exam_result_list_view.dart';
import 'package:app_vcr/features/courses/presentation/views/payment_web_view.dart';
import 'package:app_vcr/features/courses/presentation/views/views.dart';
import 'package:app_vcr/features/courses/presentation/widgets/dynamics/load_dynamic_view_widget.dart';
import 'package:app_vcr/features/home/presentation/screens/notification_screen.dart';
import 'package:app_vcr/features/home/presentation/screens/preferences_screen.dart';
import 'package:app_vcr/features/home/presentation/views/logros_view.dart';
import 'package:app_vcr/features/messages/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/messages/presentation/screens/screens.dart';
import 'package:app_vcr/features/ranking/presentation/views/clasificacion_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';
import 'package:app_vcr/config/router/app_router_notifier.dart';
import 'package:app_vcr/features/auth/presentation/providers/providers.dart';
import 'package:app_vcr/features/auth/presentation/screens/screens.dart';
import 'package:app_vcr/features/home/presentation/screens/scaffold_with_nested_navigation.dart';
import 'package:app_vcr/features/home/presentation/screens/screens.dart';
import 'package:app_vcr/features/home/presentation/views/views.dart';
import 'package:app_vcr/features/profile/presentation/views/profile_view.dart';
import 'package:app_vcr/features/shared/presentation/screens/screens.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shell1NavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell1');
final _shell2NavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell2');
final _shell3NavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell3');
final _shell4NavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell4');
final _shell5NavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell5');
final _shell6NavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell6');
final _shell7NavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell7');

final goRouterProvider = Provider(
  (ref) {
    final goRouterNotifier = ref.read(goRouterNotifierProvider);
    return GoRouter(
      // Define la ubicación inicial
      initialLocation: "/splash",
      navigatorKey: _rootNavigatorKey,
      // Proporciona el notificador para actualizaciones
      refreshListenable: goRouterNotifier,
      debugLogDiagnostics: true,
      routes: [
        // Splash screen
        GoRoute(
          path: "/splash",
          builder: (context, state) => const SplashScreen(),
        ),
        // Pantalla de inicio de sesión
        GoRoute(
          path: "/",
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
            path: "/mensajes",
            builder: (context, state) => const MessagesScreen(),
            routes: [
              GoRoute(
                path: "chat",
                builder: (context, state) {
                  ContactsMessagesResponse message =
                      state.extra as ContactsMessagesResponse;
                  return ChatScreen(message: message);
                },
              ),
            ]),
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return ScaffoldWithNestedNavigation(
              key: state.pageKey,
              navigationShell: navigationShell,
            );
          },
          branches: [
            StatefulShellBranch(
              navigatorKey: _shell1NavigatorKey,
              routes: [
                GoRoute(
                  path: "/inicio",
                  pageBuilder: (context, state) {
                    return NoTransitionPage(
                      key: state.pageKey,
                      child: const InicioView(),
                    );
                  },
                  routes: [
                    GoRoute(
                      path: "perfil",
                      pageBuilder: (context, state) {
                        return NoTransitionPage(
                          key: state.pageKey,
                          child: const ProfileView(),
                        );
                      },
                    ),
                    GoRoute(
                      path: "Notificaciones",
                      pageBuilder: (context, state) {
                        return NoTransitionPage(
                          key: state.pageKey,
                          child: const NotificationsScreen(),
                        );
                      },
                    ),
                    GoRoute(
                      path: "Preferencias",
                      pageBuilder: (context, state) {
                        return NoTransitionPage(
                          key: state.pageKey,
                          child: const CategoriesGridScreen(),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _shell2NavigatorKey,
              routes: [
                GoRoute(
                    path: "/mi-aprendizaje",
                    pageBuilder: (context, state) {
                      return NoTransitionPage(
                        key: state.pageKey,
                        child:
                            const AprendizajeView(commingFrom: "aprendizaje"),
                      );
                    },
                    routes: [
                      GoRoute(
                        path: "course-temary",
                        pageBuilder: (context, state) {
                          return NoTransitionPage(
                            key: state.pageKey,
                            child: const CourseTemaryView(),
                          );
                        },
                        routes: [
                          GoRoute(
                            path: "course-detail",
                            pageBuilder: (context, state) {
                              final extra = state.extra as Map<String, dynamic>?;
                              String urlVideo = extra?['urlVideo'] as String? ?? '';
                              final List<Module> modules = extra?['modules'] as List<Module>? ?? [];
                              return NoTransitionPage(
                                key: state.pageKey,
                                child: CourseDetailView(urlVideo: urlVideo, modules: modules),

                              );
                            },
                            routes: [
                              GoRoute(
                                path: "examen-course",
                                pageBuilder: (context, state) {
                                  String courseId = state.extra as String;
                                  return NoTransitionPage(
                                    key: state.pageKey,
                                    child: ExamCourseView(courseId: courseId),
                                  );
                                },
                              ),

                              //class dynamics route

                              GoRoute(
                                path: "dynamics",
                                pageBuilder: (context, state) {
                                  String classId = state.extra as String;
                                  return NoTransitionPage(
                                    key: state.pageKey,
                                    child:
                                        LoadDynamicViewWidget(classId: classId),
                                  );
                                },
                              ),

                              GoRoute(
                                  path: "examen-result",
                                  pageBuilder: (context, state) {
                                    return NoTransitionPage(
                                      key: state.pageKey,
                                      child: const ExamResultView(),
                                    );
                                  },
                                  routes: [
                                    GoRoute(
                                      path: "examen-result-list",
                                      pageBuilder: (context, state) {
                                        return NoTransitionPage(
                                          key: state.pageKey,
                                          child: const ExamResultsScreen(),
                                        );
                                      },
                                    ),
                                  ])
                            ],
                          ),
                        ],
                      ),
                    ]),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _shell3NavigatorKey,
              routes: [
                GoRoute(
                    path: "/marketplace",
                    pageBuilder: (context, state) {
                      return const NoTransitionPage(
                        child: MarketplaceView(),
                      );
                    },
                    routes: [
                      GoRoute(
                        path: "marketplace-course-detail",
                        pageBuilder: (context, state) {
                          dynamic course = state.extra as dynamic;
                          return NoTransitionPage(
                            key: state.pageKey,
                            child: MarketplaceCourseDetailView(
                              course: course,
                            ),
                          );
                        },
                      ),
                      //PaymentWebView
                      GoRoute(
                        path: "payment-webview",
                        pageBuilder: (context, state) {
                          String url = state.extra as String;
                          return NoTransitionPage(
                            key: state.pageKey,
                            child: PaymentWebView(
                              paymentUrl: url,
                            ),
                          );
                        },
                      ),
                    ]),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _shell4NavigatorKey,
              routes: [
                GoRoute(
                    path: "/examenes",
                    pageBuilder: (context, state) {
                      return const NoTransitionPage(
                        child: ExamenesView(),
                      );
                    },
                    routes: [
                      GoRoute(
                        path: "examenes-detail",
                        pageBuilder: (context, state) {
                          String courseId = state.extra as String;

                          return NoTransitionPage(
                            key: state.pageKey,
                            child: ExamDetailView(
                              courseId: courseId,
                            ),
                          );
                        },
                      ),
                      GoRoute(
                        path: "examen-course",
                        pageBuilder: (context, state) {
                          String courseId = state.extra as String;

                          return NoTransitionPage(
                            key: state.pageKey,
                            child: ExamCourseView(
                              courseId: courseId,
                            ),
                          );
                        },
                      ),
                      GoRoute(
                          path: "examen-result",
                          pageBuilder: (context, state) {
                            return NoTransitionPage(
                              key: state.pageKey,
                              child: const ExamResultView(),
                            );
                          },
                          routes: [
                            GoRoute(
                              path: "examen-result-list",
                              pageBuilder: (context, state) {
                                return NoTransitionPage(
                                  key: state.pageKey,
                                  child: const ExamResultsScreen(),
                                );
                              },
                            ),
                          ]),
                    ]),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _shell5NavigatorKey,
              routes: [
                GoRoute(
                  path: "/certificaciones",
                  pageBuilder: (context, state) {
                    return const NoTransitionPage(
                      child: CertificacionesView(),
                    );
                  },
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _shell6NavigatorKey,
              routes: [
                GoRoute(
                  path: "/logros",
                  pageBuilder: (context, state) {
                    return const NoTransitionPage(
                      child: LogrosView(),
                    );
                  },
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _shell7NavigatorKey,
              routes: [
                GoRoute(
                  path: "/clasificacion",
                  pageBuilder: (context, state) {
                    return NoTransitionPage(
                      key: state.pageKey,
                      child:
                          const AprendizajeView(commingFrom: "clasificacion"),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ],
      redirect: (context, state) {
        final authStatus = goRouterNotifier.authStatus;
        final isGoingTo = state.matchedLocation;
        if (authStatus == AuthStatus.notAuthenticated) {
          return "/";
        }
        if (authStatus == AuthStatus.authenticated) {
          if (isGoingTo == "/splash" || isGoingTo == "/") {
            return "/inicio";
          }
        }

        return null;
      },
    );
  },
);

final items = [
  HomeItem(
    name: "Inicio",
    iconData: Icons.home_outlined,
  ),
  HomeItem(
    name: "Mi aprendizaje",
    iconData: Icons.book_outlined,
  ),
  HomeItem(
    name: "Marketplace",
    iconData: Icons.store_outlined,
  ),
  HomeItem(
    name: "Mis exámenes",
    iconData: Icons.file_open_outlined,
  ),
  HomeItem(
    name: "Mis certificaciones",
    iconData: Icons.school_outlined,
  ),
  HomeItem(
    name: "Logros",
    iconData: Icons.grid_view_outlined,
  ),
  HomeItem(
    name: "Clasificación",
    iconData: Icons.auto_graph,
  ),
];
