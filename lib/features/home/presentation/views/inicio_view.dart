import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/auth/presentation/providers/auth_provider.dart';
import 'package:app_vcr/features/dashboard/presentation/providers/providers.dart';
import 'package:app_vcr/features/dashboard/presentation/widgets/body_dashboard.dart';
import 'package:app_vcr/features/messages/presentation/providers/full_contacts_provider.dart';
import 'package:app_vcr/features/messages/presentation/providers/providers.dart';
import 'package:app_vcr/features/shared/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class InicioView extends ConsumerStatefulWidget {
  const InicioView({super.key});

  @override
  InicioViewState createState() => InicioViewState();
}

class InicioViewState extends ConsumerState<InicioView> {
  @override
  void initState() {
    super.initState();

    final userId = ref.read(authProvider).user!.id.toString();
    final dashboardAttributesState = ref.read(dashboardAttributesProvider);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (dashboardAttributesState.attributes == null) {
        ref.read(dashboardAttributesProvider.notifier).getAttributes();
        ref
            .read(messagesListContactsProvider.notifier)
            .getListContactsMsg(userId);
        
        // version 1.5
        ref
          .read(listMessagesProvider.notifier).getListMsg();
        // ref
        //   .read(sellsProvider.notifier).getSells();

        ref.read(userPhotoProvider.notifier).state =
            ref.read(authProvider).user!.photo;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final dashboardAttributesState = ref.watch(dashboardAttributesProvider);
    final messagesListContactsState = ref.watch(messagesListContactsProvider);
    final userId = ref.read(authProvider).user!.id.toString();
    final userPhoto = ref.read(authProvider).user!.photo;
    return _buildBody(ref, dashboardAttributesState, messagesListContactsState,
        userId, userPhoto);
  }

  _buildBody(
    WidgetRef ref,
    DashboardAttributesState dashboardAttributesState,
    MessagesListContactsState messagesListContactsState,
    String userId,
    String userPhoto,
  ) {
    if (dashboardAttributesState.isLoading ||
        messagesListContactsState.isLoading) {
      return const Center(child: CircularProgressIndicator(strokeWidth: 2));
    } else if (dashboardAttributesState.attributes != null &&
        messagesListContactsState.messagesContacts != null) {
      return const BodyDashboard();
    } else if (dashboardAttributesState.errorMessage.isNotEmpty) {
      return RetryWidget(
          errorMessage: dashboardAttributesState.errorMessage,
          onPressed: () async {
            await ref
                .read(dashboardAttributesProvider.notifier)
                .getAttributes();
          });
    } else if (messagesListContactsState.errorMessage.isNotEmpty) {
      return RetryWidget(
          errorMessage: messagesListContactsState.errorMessage,
          onPressed: () async {
            await ref
                .read(messagesListContactsProvider.notifier)
                .getListContactsMsg(userId);
          });
    } else {
      return Center(
        child: Text(
          "No se pudo obtener la información.",
          style: subtitleHomeBoldStyle(),
        ),
      );
    }
  }
}
