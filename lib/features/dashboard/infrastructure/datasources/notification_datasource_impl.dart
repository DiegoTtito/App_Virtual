import 'dart:convert';

import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/dashboard/domain/domain.dart';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NotificationsDatasourceImpl extends NotificationDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));

  @override
  Future<List<NotificationEntity>> getNotifications(String token) async {
    try {
      
      dio.options.headers["Authorization"] = "Bearer $token";
      
      final response = await dio.get("/notifications/list");
      
      if (response.data is List) {
        // Convertir los datos de courses a la lista de entidades
      
        List<NotificationEntity> notifications =
            notificationsEntityFromJson(response.data);
            
      
        return notifications;
      } else {
        return [];
      }
    } catch (e) {
      throw handleError(e);
    }
  }

}
