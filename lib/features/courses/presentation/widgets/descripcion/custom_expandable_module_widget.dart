import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/presentation/providers/providers.dart';
import 'package:app_vcr/features/video/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomExpandableModuleWidget extends ConsumerWidget {
  const CustomExpandableModuleWidget({
    Key? key,
    required this.colorExpandable,
    required this.module,
  }) : super(key: key);

  final Module module;
  final Color colorExpandable;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        color: colorExpandable,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ExpansionTile(
        iconColor: ColorsCustom.colorPromolider,
        collapsedIconColor: ColorsCustom.colorPromolider,
        textColor: ColorsCustom.colorPromolider,
        backgroundColor: Colors.white,
        title: Text(
          module.name,
        ),
        children: <Widget>[
          ListView.builder(
            shrinkWrap: true,
            itemCount: module.lessons.length,
            itemBuilder: (BuildContext context, int index) {
              Lesson lesson = module.lessons[index];
              return ListTile(
                onTap: () {
                  ref
                      .read(courseIdSelectedProvider.notifier)
                      .update((state) => module.lessons[index].id.toString());
                  ref
                      .read(videoStreamProvider.notifier)
                      .getStreamVideo(module.lessons[index].id.toString());
                },
                title: Text(lesson.name),
                subtitle: Text(lesson.description),
              );
            },
          ),
        ],
      ),
    );
  }
}
