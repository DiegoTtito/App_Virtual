
import 'package:app_vcr/features/dashboard/domain/domain.dart';
import 'package:app_vcr/features/dashboard/infrastructure/infrasctructure.dart';
import 'package:flutter/material.dart';

class NotificationsRepositoryImpl extends NotificationRepository {
  final NotificationDatasource datasource;

  NotificationsRepositoryImpl({NotificationDatasource? datasource})
      : datasource = datasource ?? NotificationsDatasourceImpl();

  @override
  Future<List<NotificationEntity>> getNotifications(String token) {
    return datasource.getNotifications(token);
  }

}
