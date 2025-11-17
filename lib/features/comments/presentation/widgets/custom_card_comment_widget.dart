import 'package:flutter/material.dart';

class CustomCardCommentWidget extends StatelessWidget {
  const CustomCardCommentWidget(
      {super.key,
      required this.name,
      required this.date,
      required this.comment,
      required this.photo});
  final String name;
  final String date;
  final String comment;
  final String photo;
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      CircleAvatar(
        backgroundImage: NetworkImage(photo),
      ),
      const SizedBox(
        width: 15,
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(
            date,
            style: const TextStyle(color: Colors.grey),
          ),
          Text(
            comment,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          )
        ],
      )
    ]);
  }
}
