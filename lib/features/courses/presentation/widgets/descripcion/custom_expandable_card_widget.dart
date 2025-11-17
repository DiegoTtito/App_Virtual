import 'package:app_vcr/config/config.dart';
import 'package:flutter/material.dart';

class CustomExpandableCardWidget extends StatelessWidget {
  CustomExpandableCardWidget(
      {super.key,
      required this.title,
      required this.body,
      required this.backgroundCard});
  final String title;
  final Widget body;
  final Color backgroundCard;
  final ExpansionTileController controller = ExpansionTileController();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: backgroundCard, borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        iconColor: ColorsCustom.colorPromolider,
        collapsedIconColor: ColorsCustom.colorPromolider,
        textColor: ColorsCustom.colorPromolider,
        backgroundColor: Colors.white,
        controller: controller,
        title: Text(
          title,
        ),
        children: <Widget>[
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.all(24),
            child: body,
          ),
        ],
      ),
    );
  }
}
