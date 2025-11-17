import 'package:app_vcr/features/auth/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomAppbarAdminWidget extends ConsumerWidget
    implements PreferredSizeWidget {
  final TabController tabController;

  const CustomAppbarAdminWidget({
    super.key,
    required this.tabController,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppBar(
      elevation: 0,
      actions: [
        IconButton(
          splashRadius: 20,
          icon: const Icon(Icons.search),
          onPressed: () {},
        ),
        IconButton(
          splashRadius: 20,
          icon: const Icon(Icons.notifications_outlined),
          onPressed: () {},
        ),
        PopupMenuButton(
          splashRadius: 20,
          onSelected: (value) {},
          elevation: 10,
          itemBuilder: (context) {
            return [
              PopupMenuItem(
                onTap: () {},
                value: 1,
                child: const Text(
                  "Perfil",
                  style: TextStyle(fontSize: 15),
                ),
              ),
              PopupMenuItem(
                onTap: () {
                  ref.read(authProvider.notifier).logoutUser();
                },
                value: 2,
                child: const Text(
                  "Salir",
                  style: TextStyle(fontSize: 15),
                ),
              ),
            ];
          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
