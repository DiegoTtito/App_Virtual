import 'package:app_vcr/features/comments/presentation/providers/comment_show_provider.dart';
import 'package:app_vcr/features/comments/presentation/widgets/widgets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ComentariosWidget extends ConsumerWidget {
  const ComentariosWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;

    final comments = ref.watch(commentShowProvider);

    return comments.isLoadingComments
        ? const Center(
            child: CircularProgressIndicator(),
          )
        : Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              const CommentSendWidget(),
              const SizedBox(
                height: 20,
              ),
              Expanded(
                child: comments.isLoadingComments
                    ? const Center(child: CircularProgressIndicator())
                    : Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: size.width * 0.05),
                        child: CommentsBoxWidget(
                          comments: comments.commentsClass!,
                        ),
                      ),
              ),
              SizedBox(
                height: size.height * 0.01,
              )
            ],
          );
  }
}
