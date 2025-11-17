import 'package:app_vcr/config/constants/env.dart';
import 'package:app_vcr/config/helper/handle_error.dart';
import 'package:dio/dio.dart';

import 'package:app_vcr/features/dashboard/domain/domain.dart';

class SellDatasourceImpl implements SellDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));

  @override
  Future<List<SellEntity>> getSells(String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/reports/last-sells?n_sells=3");

      if (response.statusCode == 200) {
        final sells = response.data['data']
            .map<SellEntity>(
                (sell) => SellEntity.fromJson(sell))
            .toList();
        return sells;
      } else {
        throw Exception(response.data['message']);
      }
    } catch (e) {
      throw handleError(e);
    }
  }

}
