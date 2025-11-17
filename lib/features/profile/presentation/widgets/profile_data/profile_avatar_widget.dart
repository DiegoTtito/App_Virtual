import 'dart:io';

import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/auth/presentation/providers/providers.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileAvatarView extends ConsumerWidget {
  const ProfileAvatarView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user!;
    final userPhoto = ref.watch(userPhotoProvider);

    Widget imageWidget;

    // Verifica si el URL de la foto del usuario inicia con 'https'
    if (userPhoto.startsWith('https')) {
      imageWidget = Image.network(
        userPhoto,
        height: 140,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const SizedBox(
            height: 60,
            child: Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.black,
              ),
            ),
          );
        },
      );
    } else {
      // Si es un path local, muestra la imagen del archivo
      imageWidget = Image.file(
        File(userPhoto),
        height: 140,
        fit: BoxFit.cover,
      );
    }

    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: imageWidget,
        ),
        InkWell(
          onTap: () async {
            ref.read(userPhotoProvider.notifier).state = user.photo;

            final CameraGalleryServiceImpl service = CameraGalleryServiceImpl();
            final photoPath = await service.selectPhotoProfile(context);
            
            if (photoPath != null) {
              ref
                  .read(authProvider.notifier)
                  .updateProfileImage(photoPath)
                  .then((value) {
                if (value) {
                  ref.read(userPhotoProvider.notifier).state = photoPath;

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Imagen actualizada correctamente'),
                      backgroundColor: ColorsCustom.colorPromolider,
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Error al actualizar la imagen'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              });
            }
          },
          child: Card(
            elevation: 7,
            shape: const CircleBorder(),
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: const Icon(
                Icons.camera_alt_outlined,
                color: ColorsCustom.colorPromolider,
                size: 30,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
