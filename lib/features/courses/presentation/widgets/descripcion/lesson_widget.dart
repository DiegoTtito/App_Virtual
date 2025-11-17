import 'dart:io';

import 'package:app_vcr/features/comments/presentation/providers/comment_show_provider.dart';
import 'package:app_vcr/features/courses/domain/entities/temary_entity.dart';
import 'package:app_vcr/features/courses/presentation/providers/course_id_selected_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/course_temary_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/dinamica/course_dinamica_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/lessons/lesson_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/lessons/lesson_videos_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/resources/course_class_resource_provider.dart';
import 'package:app_vcr/features/video/infrastructure/models/generate_video_thumbnail.dart';
import 'package:app_vcr/features/video/presentation/providers/video_stream_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LessonWidget extends ConsumerStatefulWidget {
  final Lesson lesson;
  final List<Module> modules;

  const LessonWidget({Key? key, required this.lesson, required this.modules}) : super(key: key);

  @override
  _LessonWidgetState createState() => _LessonWidgetState();
}

class _LessonWidgetState extends ConsumerState<LessonWidget> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref
        .read(videoUrlProvider(widget.lesson.id.toString()).notifier)
        .fetchVideoUrl(widget.lesson.id.toString()));
  }

  void loadDynamic(String classId) {
    ref
        .read(courseDinamicaProvider.notifier)
        .getActiveDynamics("class", classId);
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenHeight = screenSize.height;
    final screenWidth = screenSize.width;
    final videoUrlState =
        ref.watch(videoUrlProvider(widget.lesson.id.toString()));

    return GestureDetector(
      onTap: () async {
        final temaryData = ref.watch(courseTemaryProvider);

        if (temaryData.temary != null &&
            temaryData.temary!.modules.isNotEmpty) {
          final lessonId = widget.lesson.id.toString();

          ref.read(videoStreamProvider.notifier).getStreamVideo(lessonId);

          final videoUrl = ref.watch(videoStreamProvider).urlVideo;

          context.go('/mi-aprendizaje/course-temary/course-detail',
              extra: {
                'videoUrl': videoUrl ?? '', 'modules': widget.modules, 'lesson': widget.lesson
              },);

          ref
              .read(courseIdSelectedProvider.notifier)
              .update((state) => lessonId);

          ref.read(commentShowProvider.notifier).getShowCommentsClass(lessonId);

          ref
              .read(classResourceProvider.notifier)
              .getCourseClassResources(toUriName(widget.lesson.name));

          ref
              .read(courseLessonProvider.notifier)
              .loadLessons(getAllLessons(temaryData.temary!));

          ref
              .read(courseIdSelectedProvider.notifier)
              .update((state) => lessonId);

          ref.read(courseLessonProvider.notifier).updateCurrentIndex(lessonId);

          loadDynamic(lessonId);
        }
      },
      child: Container(
        margin: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            videoUrlState.isLoading
                ? defaultImageWidget(screenWidth, screenHeight)
                : getThumbnail(videoUrlState.urlVideo, screenWidth,
                    screenHeight, widget.lesson.id),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.lesson.name,
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      widget.lesson.time == null
                          ? '00:00 mins'
                          : '${widget.lesson.time} mins',
                      style: TextStyle(fontSize: 15.0, color: Colors.grey[600]),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String toUriName(String name) {
    return name.replaceAll(' ', '%20');
  }

  Widget getThumbnail(
      String? url, double screenWidth, double screenHeight, int lessonId) {
    if (url == null) {
      return const SizedBox();
    }

    return FutureBuilder(
      future: GenerateVideoThumbnail.getThumbnail(url, lessonId.toString()),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return defaultImageWidget(screenWidth, screenHeight);
        } else if (snapshot.hasData) {
          File imageThumbnail = snapshot.data as File;
          return Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: screenWidth * 0.34,
                height: screenHeight * 0.11,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                  image: DecorationImage(
                    fit: BoxFit.fill,
                    image: FileImage(imageThumbnail),
                  ),
                ),
              ),
              url == "500-ERROR-SERVER"
                  ? const SizedBox()
                  : const CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.black45,
                      child: Icon(
                        Icons.play_arrow,
                        color: Colors.white,
                        size: 25,
                      ),
                    )
            ],
          );
        } else {
          GenerateVideoThumbnail.getDefaultThumbnail(lessonId.toString());
          return Container(
            width: screenWidth * 0.34,
            height: screenHeight * 0.11,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5),
              image: const DecorationImage(
                fit: BoxFit.fill,
                image: NetworkImage(
                    "https://images.wondershare.com/recoverit/article/2019/11/common-video-errors-01.jpg"),
              ),
            ),
          );
        }
      },
    );
  }

  Widget defaultImageWidget(double screenWidth, double screenHeight) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: screenWidth * 0.34,
          height: screenHeight * 0.11,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(5),
            image: const DecorationImage(
              fit: BoxFit.fill,
              image: NetworkImage(
                  "https://images.wondershare.com/recoverit/article/2019/11/common-video-errors-01.jpg"),
            ),
          ),
        ),
        const CircularProgressIndicator(
          strokeWidth: 2,
          color: Colors.white,
        ),
      ],
    );
  }
}
