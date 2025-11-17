import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/auth/presentation/providers/providers.dart';
import 'package:app_vcr/features/courses/presentation/providers/providers.dart';
import 'package:app_vcr/features/courses/presentation/widgets/widgets.dart';
import 'package:app_vcr/features/user/presentation/providers/providers.dart';
 import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MarketplaceViewWidget extends ConsumerWidget {
  const MarketplaceViewWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;
    final courseReleased = ref.watch(courseReleasedProvider);
    final courseRelated = ref.watch(courseRelatedProvider);
    final temary = ref.watch(courseTemaryProvider);
    final user = ref.watch(authProvider).user;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: size.height * 0.02,
              ),
              Text(
                'Más recientes',
                style: titleMarketplaceStyle(),
              ),
              SizedBox(
                height: size.height * 0.01,
              ),
              SizedBox(
                width: size.width * 1,
                height: size.height * 0.38,
                child: courseReleased.isLoading
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : courseReleased.courses == null ||
                            courseReleased.courses!.isEmpty
                        ? const Center(
                            child: Text('No hay cursos recientes'),
                          )
                        : ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: courseReleased.courses!.length,
                            itemBuilder: (context, index) {
                              return SizedBox(
                                width: size.width * 0.48,
                                child: GestureDetector(
                                  onTap: () async {
                                    ref
                                        .read(userDataProvider.notifier)
                                        .getUserWallet(user!.id.toString());

                                    ref
                                        .read(courseTemaryProvider.notifier)
                                        .getTemary(courseReleased
                                            .courses![index].id
                                            .toString());
                                    ref
                                        .read(courseDetailsProvider.notifier)
                                        .getDetailsCourses(courseReleased
                                            .courses![index].id
                                            .toString());

                                    context.push(
                                      '/marketplace/marketplace-course-detail',
                                      extra: courseReleased.courses![index],
                                    );
                                    ref
                                        .read(courseIdSelectedProvider.notifier)
                                        .update((state) =>
                                            temary.temary?.modules[0].lessons[0]
                                                .id
                                                .toString() ??
                                            '16');
                                  },
                                  child: MarketCourseCardWidget(
                                    course: courseReleased.courses![index],
                                  ),
                                ),
                              );
                            },
                          ),
              ),
              SizedBox(
                height: size.height * 0.03,
              ),
              Text(
                'Todos los cursos',
                style: titleMarketplaceStyle(),
              ),

              //TODO: Categorias
              SizedBox(
                height: size.height * 0.01,
              ),
              SizedBox(
                width: size.width * 1,
                height: size.height * 0.38,
                child: courseRelated.isLoading
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : courseRelated.courses == null ||
                            courseRelated.courses!.isEmpty
                        ? const Center(
                            child: Text('No hay cursos'),
                          )
                        : ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: courseRelated.courses!.length,
                            itemBuilder: (context, index) {
                              return SizedBox(
                                width: size.width * 0.48,
                                child: GestureDetector(
                                  onTap: () async {
                                    ref
                                        .read(userDataProvider.notifier)
                                        .getUserWallet(user!.id.toString());

                                    ref
                                        .read(courseTemaryProvider.notifier)
                                        .getTemary(courseRelated
                                            .courses![index].id
                                            .toString());
                                    ref
                                        .read(courseDetailsProvider.notifier)
                                        .getDetailsCourses(courseRelated
                                            .courses![index].id
                                            .toString());

                                    context.push(
                                      '/marketplace/marketplace-course-detail',
                                      extra: courseRelated.courses![index],
                                    );
                                    ref
                                        .read(courseIdSelectedProvider.notifier)
                                        .update((state) =>
                                            temary.temary?.modules[0].lessons[0]
                                                .id
                                                .toString() ??
                                            '16');
                                  },
                                  child: MarketCourseCardWidget(
                                    course: courseRelated.courses![index],
                                  ),
                                ),
                              );
                            },
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
