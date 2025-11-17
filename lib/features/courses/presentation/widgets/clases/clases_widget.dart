import 'package:app_vcr/features/comments/presentation/providers/comment_show_provider.dart';
//import 'package:app_vcr/features/courses/domain/entities/course_entity.dart';
import 'package:app_vcr/features/courses/presentation/providers/course_id_selected_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/dinamica/course_dinamica_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/lessons/lesson_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/resources/course_class_resource_provider.dart';
//import 'package:app_vcr/features/courses/presentation/widgets/descripcion/lesson_widget.dart';
import 'package:app_vcr/features/video/presentation/providers/video_stream_provider.dart';
import 'package:flutter/material.dart';
import 'package:app_vcr/features/courses/domain/entities/temary_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ClasesWidget extends ConsumerWidget{

final List<Module> modules;
final Lesson currenLesson;
final String urlVideo;

const ClasesWidget({
    super.key,
    required this.modules,
    required this.currenLesson,
    required this.urlVideo,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (modules.isEmpty) {
      return const Center(
        child: Text("No hay módulos disponibles"),
      );
    }

    return Scaffold(
      body: ListView.builder(
        itemCount: modules.length,
        itemBuilder: (context,index) {
          Module module = modules[index];

          bool isCurrentModule =
              module.lessons.any((lesson) => lesson.id == currenLesson.id);

          bool isCurrentExpanded = false;
        
          return Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Container(
                decoration: BoxDecoration(
                  color: isCurrentModule ? const Color(0xFF1AE800) : Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    )
                  ]
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: ExpansionTile(
                    backgroundColor: isCurrentModule ? const Color(0xFF1AE800) : Colors.white,
                    expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
                    initiallyExpanded: isCurrentExpanded,
                    clipBehavior: Clip.antiAlias,
                    title:  Text(
                        module.name,
                        style: TextStyle(
                          color: isCurrentModule ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    children: module.lessons.asMap().entries.map((entry) {

                      int lessonIndex = entry.key;
                      var lesson = entry.value;

                      bool isCurrentLesson = lesson.id == currenLesson.id;

                      return Container(
                        color: Colors.white,
                        child: Column(
                          children: [
                            if (lessonIndex != 0)
                              const Divider(
                                color: Colors.grey,
                                height: 1,
                                thickness: 1,
                                indent: 16,
                                endIndent: 16,
                              ),
                            GestureDetector(
                              onTap: () async {

                                isCurrentExpanded = true;
                                
                                final lessonId = lesson.id.toString();
                                
                                ref.read(videoStreamProvider.notifier).getStreamVideo(lessonId);
                                
                                ref.read(courseIdSelectedProvider.notifier)
                                    .update((state) => lessonId);

                                ref.read(commentShowProvider.notifier)
                                    .getShowCommentsClass(lessonId);

                                ref.read(classResourceProvider.notifier)
                                    .getCourseClassResources(
                                        lesson.name.replaceAll(' ', '%20'));

                                ref.read(courseLessonProvider.notifier)
                                    .updateCurrentIndex(lessonId);

                                ref.read(courseDinamicaProvider.notifier)
                                    .getActiveDynamics("class", lessonId);

                                final videoStream = ref.read(videoStreamProvider);

                                if (context.mounted) {
                                  context.go(
                                    '/mi-aprendizaje/course-temary/course-detail',
                                    extra: {
                                      'videoUrl': videoStream.urlVideo ?? '',
                                      'modules': modules,
                                      'lesson': lesson
                                    }
                                  );
                                }
                              },
                              child: ListTile(
                                title: Row(
                                  children: [
                                    // ignore: unrelated_type_equality_checks
                                    Icon(
                                      isCurrentLesson ? Icons.brightness_1 : Icons.brightness_1_outlined,
                                      color: isCurrentLesson ? const Color(0xFF1AE800) : Colors.black
                                      ),
                                    const SizedBox(width: 8),
                                    Flexible(child: Text(lesson.name, overflow: TextOverflow.ellipsis,)),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                  }).toList(),
                ),
                  ) 
                  
              ),
              )
              
            );
          }
        ),
      ); 
    }
}