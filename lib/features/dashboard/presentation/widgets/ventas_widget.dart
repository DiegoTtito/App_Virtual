import 'package:app_vcr/config/config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app_vcr/features/dashboard/presentation/providers/providers.dart';

class VentasWidget extends ConsumerWidget {
  const VentasWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;
    // final sells = ref.watch(sellsProvider).sells!;
    return SizedBox(
      height: size.height * 0.3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _RowTittle(),
           _noMessages()
          // sells.isEmpty
          //     ? _noMessages()
              // :  Expanded(
              //   child: Container(
              //     child: SingleChildScrollView(
              //       child: Column(
              //               children: sells.map((e) {
              //                 return InkWell(
              //                   onTap: (){

              //                   },
              //                   child: Container(
              //                       margin: const EdgeInsets.symmetric(vertical: 12),
              //                       child: Row(
              //                         //mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                         children: [
              //                           ClipRRect(
              //                             borderRadius: BorderRadius.circular(50),
              //                             child: Image.asset(
              //                               "assets/images/avatar1.png",
              //                               height: 40,
              //                               width: 40,
              //                               fit: BoxFit.cover,
              //                             )
              //                           ),
              //                           const SizedBox(width: 10),
              //                           SizedBox(
              //                                 child: Text(e.title, style: subtitleHomeBoldStyle()),
              //                           ),
              //                           const SizedBox(width: 10),
              //                           SizedBox(
              //                                 child: Text("\$${e.price}", style: subtitleHomeBoldStyle()),
              //                           ),
              //                         ],
              //                       ),
              //                     ),
              //                 );
              //               }).toList(),
              //             ),
              //     ),
              //   ),
              // ),
        ],
      ),
    );
  }


  Expanded _noMessages() {
    return Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Center(
                  child: Icon(
                    Icons.face_retouching_off_sharp,
                    size: 40,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  "Sin resultados.",
                  style: subtitleHomeBoldStyle().copyWith(
                    color: Colors.grey[600],
                  ),
                )
              ],
            ),
          );
  }
}

class _RowTittle extends StatelessWidget {
  const _RowTittle();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text("Ventas", style: titleHomeStyle()),
        const Spacer(),
        TextButton(
          child: Text(
            "Ver todo",
            style: subtitleLoginStyle().copyWith(
              color: Colors.grey[600],
            ),
          ),
          onPressed: () {},
        ),
      ],
    );
  }
}



