import 'package:app_vcr/features/dashboard/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';

class BodyDashboard extends StatelessWidget {
  const BodyDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        children: [
          RowAttributes(),
          MessagesWidget(),
          VentasWidget(),
        ],
      ),
    );
  }
}
