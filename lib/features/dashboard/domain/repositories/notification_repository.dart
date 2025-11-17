import 'package:app_vcr/features/dashboard/domain/domain.dart';
import 'package:flutter/material.dart';

abstract class NotificationRepository {
  Future<List<NotificationEntity>> getNotifications(String token);
}
