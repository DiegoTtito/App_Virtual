import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/dashboard/infrastructure/infrasctructure.dart';
import 'package:app_vcr/features/dashboard/presentation/providers/dashboard_attributes_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RowAttributes extends ConsumerWidget {
  const RowAttributes({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    DashboardAttributesModel dashboardAttributes =
        ref.watch(dashboardAttributesProvider).attributes!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 35),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _AttributeItem(
            name: "Cursos",
            value: dashboardAttributes.totalCourses.toString(),
          ),
          _AttributeItem(
            name: "Mis ventas",
            value: "\$ ${dashboardAttributes.totalPayments.toStringAsFixed(2)}",
          ),
          _AttributeItem(
            name: "Membresía",
            value: dashboardAttributes.accountType.toString(),
          ),
          _AttributeItem(
            name: "Afiliados",
            value: dashboardAttributes.totalClients.toString(),
          ),
        ],
      ),
    );
  }
}

class _AttributeItem extends StatelessWidget {
  final String name;
  final String value;
  const _AttributeItem({
    required this.name,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: subtitleHomeBoldStyle()),
        const SizedBox(height: 5),
        Text(name, style: subtitleHomeBoldStyle()),
      ],
    );
  }
}
