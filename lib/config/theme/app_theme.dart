import 'package:app_vcr/config/theme/colors_custom.dart';
import 'package:flutter/material.dart';

class AppTheme {
  ThemeData getTheme() => ThemeData(
        //useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        unselectedWidgetColor: ColorsCustom.colorPromolider,
        colorScheme: ColorScheme.fromSeed(
          seedColor: ColorsCustom.colorPromolider,
          primary: ColorsCustom.colorPromolider,
        ),
        appBarTheme: const AppBarTheme(
          //color: ColorsCustom.colorPromolider,
          elevation: 0.0,
        ),
        sliderTheme: const SliderThemeData(
          trackHeight: 4,
          // Ajusta el radio del pulgar del Slider
          thumbShape: RoundSliderThumbShape(enabledThumbRadius: 7),
          // Ajusta el radio del overlay del Slider
          overlayShape: RoundSliderOverlayShape(overlayRadius: 5),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: ColorsCustom.colorPromolider,
            foregroundColor: Colors.black,
          ),
        ),
        popupMenuTheme: const PopupMenuThemeData(
          color: Colors.white,
        ),
      );
}
