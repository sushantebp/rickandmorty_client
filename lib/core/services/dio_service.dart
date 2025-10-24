import 'package:dio/dio.dart';
import 'package:rickandmorty_client/core/config/app_config.dart';

class DioService {
  static final dio = Dio(BaseOptions(baseUrl: AppConfig.apiUrl))
    ..interceptors.add(LogInterceptor(requestBody: true));
}
