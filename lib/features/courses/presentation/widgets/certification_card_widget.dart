import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/domain/entities/course_purchased_entity.dart';
import 'package:flutter/material.dart';

// ignore: camel_case_types
class certification_card_widget extends StatelessWidget {
  const certification_card_widget({
    super.key,
    required this.size,
    required this.course,
  });

  final Size size;
  final CoursePurchasedEntity course;

  @override
  Widget build(BuildContext context) {
    return Container(
    width: size.width*0.95,
    decoration: BoxDecoration(
      color: ColorsCustom.backgroundGrey,
      borderRadius: BorderRadius.circular(12),
    ),
    padding: const EdgeInsets.all(8),
    child: Row(
      children: [
        Image.network(
        course.urlPortada,
        height: size.height * 0.2,
        width: size.width * 0.4,
        fit: BoxFit.fill,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) {
            return child;
          }
    
          return const SizedBox(
            height: 60,
            child: Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.black,
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Center(
            child: Container(
              height: size.height * 0.15,
              decoration: const BoxDecoration(
                  color: ColorsCustom.backgroundGrey),
              child: const Icon(Icons.image_not_supported_rounded),
            ),
          );
        },
      ),
      const SizedBox(width: 8),
        Expanded(
          child: Text(
            course.title,
            style: cardTitle(),
            textAlign: TextAlign.start,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    )
    );
  }
}
