import 'package:app_vcr/config/config.dart';
import 'package:flutter/material.dart';

class HeaderBoxWidget extends StatelessWidget {
  const HeaderBoxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SizedBox(
      width: size.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Image.asset(
                'assets/images/logo.png',
                width: size.width*0.5,
                height:size.height*0.2,
              ),
            ),
          ),
          //SizedBox(height: size.height * 0.05),
          Text(
            'Iniciar sesión',
            style: titleLoginStyle(),
            ),
          SizedBox(height: size.height * 0.015),
          Text(
            'Por favor inicie sesión en su cuenta y comience la aventura',
            maxLines: 2,
            style: subtitleLoginStyle(),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: size.height * 0.02),
        ],
        ),
    );
  }
}
