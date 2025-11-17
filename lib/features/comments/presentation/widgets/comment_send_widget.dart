import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_vcr/features/auth/presentation/providers/auth_provider.dart';
import 'package:app_vcr/features/comments/presentation/providers/comment_send_provider.dart';
import 'package:app_vcr/features/comments/presentation/providers/comment_show_provider.dart';
import 'package:app_vcr/features/comments/presentation/widgets/widgets.dart';
import 'package:app_vcr/features/courses/presentation/providers/course_details_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/course_id_selected_provider.dart';
import 'package:app_vcr/features/courses/presentation/providers/lessons/lesson_provider.dart';

// Provider para manejar el estado del comentario
final commentTextProvider = StateProvider<String>((ref) => '');

class CommentSendWidget extends ConsumerWidget {
  const CommentSendWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user!;
    final course = ref.watch(courseDetailsProvider);
    final size = MediaQuery.of(context).size;
    final commentText = ref.watch(commentTextProvider);

    return SizedBox(
      width: size.width * 0.9,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(user.photo),
            radius: 30,
          ),
          const SizedBox(width: 5),
          SizedBox(
            height: 60,
            width: size.width * 0.60,
            child: CustomTextFormFieldComment(
              hint: 'Escribe un comentario...',
              maxLines: 3,
              style: const TextStyle(fontSize: 16, color: Colors.black),
              onChanged: (text) {
                ref.read(commentTextProvider.notifier).state = text;
              },
            ),
          ),
          const SizedBox(width: 5),
          Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(
              color: commentText.isNotEmpty ? Colors.green : Colors.grey,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 4),
              child: IconButton(
                onPressed: commentText.isNotEmpty
                    ? () {
                        final comment = ref.read(commentTextProvider);

                        //print user.id.toString(), course.course!.userId.toString(), classId, comment

                        print(
                            "DATAAAA COMMENT :${user.id} - ${course.course!.userId} -  $comment");

                        ref.read(commentSendProvider.notifier).sendCommentClass(
                            user.id.toString(),
                            course.course!.userId.toString(),
                            ref
                                .read(courseLessonProvider)
                                .currentLesson
                                .id
                                .toString(),
                            comment);

                        ref.read(commentTextProvider.notifier).state = '';

                        // update the comments
                        ref
                            .read(commentShowProvider.notifier)
                            .getShowCommentsClass(ref
                                .read(courseLessonProvider)
                                .currentLesson
                                .id
                                .toString());
                      }
                    : null,
                icon: const Icon(
                  Icons.send,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
