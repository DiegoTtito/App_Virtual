import 'package:app_vcr/config/theme/colors_custom.dart';
import 'package:app_vcr/features/auth/presentation/widgets/header_box_widget.dart';
import 'package:app_vcr/features/auth/presentation/widgets/login_widget.dart';
import 'package:flutter/material.dart';
// import 'package:promolider/screens/menu/navigation_menu.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: ColorsCustom.darkColor,
        resizeToAvoidBottomInset: true,
        body: Container(
          height: size.height,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              HeaderBoxWidget(),
              LoginWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
