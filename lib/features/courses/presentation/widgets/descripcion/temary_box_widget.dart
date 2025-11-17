import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TemaryBoxWidget extends ConsumerWidget {
  final TemaryEntity temary;
  final Color colorExpandable;

  const TemaryBoxWidget({
    super.key,
    required this.temary,
    required this.colorExpandable,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return temary.modules.isEmpty
        ? const Center(
            child: Text('Temario no disponible'),
          )
        : ListView.builder(
            itemCount: temary.modules.length,
            itemBuilder: (BuildContext context, int index) {
              Module module = temary.modules[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: CustomExpandableModuleWidget(
                  module: module,
                  colorExpandable: colorExpandable,
                ),
              );
            },
          );
  }
}
