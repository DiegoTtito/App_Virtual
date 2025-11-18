import 'package:app_vcr/config/config.dart';

import 'package:app_vcr/features/shared/presentation/widgets/widgets.dart';

import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';

class MarketCourseCardWidget extends StatelessWidget {
  final dynamic course;
  final VoidCallback onCourseTap;

  const MarketCourseCardWidget({
    Key? key,
    required this.course,
    required this.onCourseTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Card(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(4.0),
            child: Image.network(
              course.urlPortada,
              height: size.height * 0.19,
              fit: BoxFit.cover,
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
                    height: size.height * 0.19,
                    decoration: const BoxDecoration(
                      color: ColorsCustom.backgroundGrey,
                    ),
                    child: const Icon(Icons.image_not_supported_rounded),
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              course.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: titleMarketplaceCourseCardStyle(),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      '\u0024${course.priceWithDiscount.toString()}',
                      style: priceMarketplaceCourseCardStyle(),
                    ),
                    const SizedBox(width: 15),
                    Text(
                      '\u0024${course.price.toStringAsFixed(2)}',
                      style: previousPriceMarketplaceCourseCardStyle(),
                    ),
                  ],
                ),

                Container(
                  decoration: const BoxDecoration(color: Colors.black),
                  child: Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Text(
                      '%${course.du.toString()}',
                      style: discountMarketplaceCourseCardStyle(),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
            child: CustomFilledButton(
              text: 'Comprar',
              buttonColor: ColorsCustom.colorPromolider,
              onPressed: onCourseTap,
            ),
          ),
        ],
      ),
    );
  }
}
