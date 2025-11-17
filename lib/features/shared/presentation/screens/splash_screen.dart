import 'package:app_vcr/config/config.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: ColorsCustom.darkColor,
      body: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(
            image: const AssetImage("assets/images/logo.png"),
            height: size.height * 0.3,
            width: size.width * 0.6,
            fit: BoxFit.scaleDown,
          )
        ],
      )),
    );
  }
}
