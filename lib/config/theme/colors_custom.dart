import 'package:flutter/material.dart';

class ColorsCustom {
  ColorsCustom._();
  static Color darkColor = const Color(0xFF131b1e);
  static const Color darkColor2 = Color(0xFF212529);
  static const Color backgroundGrey = Color(0xFFF2F3F5);

  static const Color colorPromolider = Color.fromRGBO(26, 230, 0, 1);
  static const Color yellow = Color(0xffFDC054);
  static const Color mediumYellow = Color(0xffFDB846);
  static const Color darkYellow = Color(0xffE99E22);
  static const Color transparentYellow = Color.fromRGBO(253, 184, 70, 0.7);
  static const Color darkGrey = Color(0xff202020);
  static const Color senderChatMessage = Color(0xFF109A68);

  static const LinearGradient mainButton = LinearGradient(colors: [
    Color.fromRGBO(236, 60, 3, 1),
    Color.fromRGBO(234, 60, 3, 1),
    Color.fromRGBO(216, 78, 16, 1),
  ], begin: FractionalOffset.topCenter, end: FractionalOffset.bottomCenter);

//mainButton2
  static const LinearGradient secondaryButton = LinearGradient(colors: [
    Color.fromRGBO(26, 230, 0, 1),
    Color.fromRGBO(26, 240, 0, 1),
    Color.fromRGBO(26, 250, 0, 1),
  ], begin: FractionalOffset.topCenter, end: FractionalOffset.bottomCenter);

  static const List<BoxShadow> shadow = [
    BoxShadow(color: Colors.black12, offset: Offset(0, 3), blurRadius: 6)
  ];
  static Color skyBlue = const Color(0xFFF1F6FB);
  static Color profileIconColor = const Color(0xFF4F7EAD);
}
