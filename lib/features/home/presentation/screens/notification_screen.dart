import 'package:app_vcr/features/dashboard/domain/entities/notification_entity.dart';
import 'package:app_vcr/features/dashboard/presentation/providers/notification_provider.dart';
import 'package:app_vcr/features/home/presentation/providers/app_bar_provider.dart';

import 'package:app_vcr/features/dashboard/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  // final List<NotificationEntity> notifications = [
  //   NotificationEntity(
  //     urlImage:
  //         "https://i.ytimg.com/vi/0q-HFJ1zy_g/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLBv-6xmDkPPUOixWFYVK8zgS5HnxQ",
  //     title: 'Curso aprobado',
  //     subtitle: 'sistema fue aprobado!',
  //     timeStamp: 'hace 3 meses',
  //   ),
  //   // ... Más notificaciones

  //   NotificationEntity(
  //     urlImage:
  //         "https://static-00.iconduck.com/assets.00/web-developer-illustration-1004x1024-wcqgbag3.png",
  //     title: 'Logro desbloqueado',
  //     subtitle: 'Obtuvo el logro de Comprador de cursos 1',
  //     timeStamp: 'hace 2 meses',
  //   ),

  //   NotificationEntity(
  //     urlImage:
  //         "https://promolider-storage-user.s3-accelerate.amazonaws.com/user_photos/5/profile_picture.jpg",
  //     title: 'Registro de Nuevo Afiliado',
  //     subtitle: 'gioperdiez diez se acaba de registrar con tu enlace',
  //     timeStamp: 'hace 1 mes',
  //   ),

  //   NotificationEntity(
  //     urlImage:
  //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSsT4qVMyOPZIOwpNfCt-xGt8RtFsteC9CBSz6u4gWu7g&s",
  //     title: 'Registro de Nuevo Afiliado',
  //     subtitle: 'elman3 diez se acaba de registrar con tu enlace',
  //     timeStamp: 'hace 1 mes',
  //   ),
  // ];

  void _goBranch() {
    ref.read(appBarProvider.notifier).update((state) => "Inicio");
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(notificationsProvider);

    if(state.isLoading){
      return Center(child: CircularProgressIndicator(),);
    }
    if(state.errorMessage.isNotEmpty){
      return Center(child: Text("Error no controlado :("),);
    }
    if(state.notifications!.isEmpty || state.notifications == null){
      return Center(child: Text("No tienes notifications"),);
    }



    return WillPopScope(
      onWillPop: () async {
        _goBranch();
        return true;
      },
      child: ListView.builder(
        itemCount: state.notifications!.length,
        itemBuilder: (context, index) {
          return NotificationTile(
            item: state.notifications![index],
          );
        },
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  final NotificationEntity item;

  const NotificationTile({
    Key? key,
    required this.item,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        // Se utiliza el constructor de CircleAvatar que toma un backgroundImage para cargar la imagen de la URL
        backgroundImage: NetworkImage(item.photo),
      ),
      title:
          Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(item.body),
      trailing:
          Text(item.time.toString().split(" ")[0].replaceAll("-", "/"), style: const TextStyle(color: Colors.grey)),
    );
  }
}
