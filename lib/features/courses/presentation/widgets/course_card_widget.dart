import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:flutter/material.dart';

class CourseCardWidget extends StatelessWidget {
  final CoursePurchasedEntity course;

  const CourseCardWidget({Key? key, required this.course}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Card(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Flexible(
            child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4.0),
                child: Image.network(
                  course.urlPortada,
                  height: size.height * 0.16,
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
              ),
            ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              course.title,
              maxLines: 1, // Establece el número máximo de líneas a 1
              overflow: TextOverflow
                  .ellipsis, // Usa puntos suspensivos para texto que excede el ancho
              style: cardTitle()
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              course.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: cardName(),
            ),
          ),
        ],
      ),
    );
  }
}
