import 'package:dio/dio.dart';

Dio buildDio() {
  return Dio(
    BaseOptions(
      baseUrl: 'https://ipinfo.io',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      responseType: ResponseType.json,
    ),
  );
}
