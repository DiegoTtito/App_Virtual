import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/comments/presentation/providers/providers.dart';
import 'package:app_vcr/features/courses/domain/entities/course_purchased_entity.dart';
import 'package:app_vcr/features/courses/presentation/providers/providers.dart';
import 'package:app_vcr/features/courses/presentation/widgets/certification_card_widget.dart';
import 'package:app_vcr/features/video/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';

class CertificationViewWidget extends ConsumerWidget {
  
  const CertificationViewWidget({super.key});
  

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courses = ref.watch(coursePurchasedProvider);
    final urlVideo = ref.watch(videoStreamProvider).urlVideo;
    final temary = ref.watch(courseTemaryProvider);
    final courseId = ref.watch(courseIdSelectedProvider);
    final size = MediaQuery.of(context).size;


    return ListView.builder(
      itemCount: courses.coursesPurchased!.length,
      itemBuilder: (_, index) {
        return GestureDetector(
            onTap: () async {
              await ref
                  .read(courseTemaryProvider.notifier)
                  .getTemary(courses.coursesPurchased![index].id.toString());
              if (temary.temary != null) {
                ref.read(courseDetailsProvider.notifier).getDetailsCourses(
                    courses.coursesPurchased![index].id.toString());
                ref.read(videoStreamProvider.notifier).getStreamVideo(
                    temary.temary!.modules[0].lessons[0].id.toString());

                VideoPlayerController? videoController;

                videoController =
                    VideoPlayerController.networkUrl(Uri.parse(urlVideo ?? ''));

                // context.go('/mi-aprendizaje/course-detail',
                //     extra: videoController);

                ref.read(courseIdSelectedProvider.notifier).update((state) =>
                    temary.temary!.modules[0].lessons[0].id.toString());
                ref
                    .read(commentShowProvider.notifier)
                    .getShowCommentsClass(courseId);
              }
            },
            
            /*child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: size.width*0.8,
              ),*/
              child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                SizedBox(height: size.height * 0.01),
                certification_card_widget(
                  size: size,
                  course: courses.coursesPurchased![index],
                  )
              ],
            ),
            );
      },
    );
  }
}

