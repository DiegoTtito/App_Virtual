import 'package:app_vcr/features/comments/domain/domain.dart';
import 'package:app_vcr/features/comments/presentation/providers/comment_show_provider.dart';
import 'package:app_vcr/features/comments/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CommentsBoxWidget extends ConsumerWidget {
  final List<CommentClassEntity> comments;
  const CommentsBoxWidget({super.key, required this.comments});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return comments.isEmpty
        ? const Center(
            child: Text(
            'Sin comentarios',
            style: TextStyle(fontSize: 18),
          ))
        : ListView.builder(
            itemCount: comments.length,
            itemBuilder: (BuildContext context, int index) {
              CommentClassEntity comment = comments[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: CustomCardCommentWidget(
                  name: comment.username,
                  date: comment.fecha,
                  comment: comment.comments,
                  photo: comment.userPhoto,
                ),
              );
            },
          );
  }
}
