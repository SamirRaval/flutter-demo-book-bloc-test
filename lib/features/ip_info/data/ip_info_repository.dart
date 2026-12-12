import 'package:dio/dio.dart';
import 'package:flutter_demo_book/features/ip_info/domain/response_data.dart';

abstract class IpInfoRepository {
  Future<ResponseData> getIpInfo();
}

class IpInfoRepositoryImpl extends IpInfoRepository {
  final Dio dio;

  IpInfoRepositoryImpl(this.dio);

  @override
  Future<ResponseData> getIpInfo() async {
    try {
      final response = await dio.get('/json');
      return ResponseData.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw Failure(_message(e));
    } catch (_) {
      throw const Failure('Something went wrong');
    }
  }

  String _message(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return 'No internet connection';
      case DioExceptionType.badResponse:
        return 'Server error ${e.response?.statusCode}';
      default:
        return 'Something went wrong';
    }
  }
}
