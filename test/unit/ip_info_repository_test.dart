import 'package:dio/dio.dart';
import 'package:flutter_demo_book/features/ip_info/data/ip_info_repository.dart';
import 'package:flutter_demo_book/features/ip_info/domain/response_data.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/test_data.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio dio;
  late IpInfoRepositoryImpl repository;

  setUp(() {
    dio = MockDio();
    repository = IpInfoRepositoryImpl(dio);
  });

  Response<dynamic> response(dynamic tIpInfoJson, int code) => Response(
    data: tIpInfoJson,
    statusCode: code,
    requestOptions: RequestOptions(path: '/json'),
  );

  DioException dioError(DioExceptionType type, {int? status}) => DioException(
    type: type,
    requestOptions: RequestOptions(path: '/json'),
    response: status == null ? null : response(null, status),
  );

  group('getIpInfo - success', () {
    test('return ipInfo on 200', () async {
      when(
        () => dio.get(any()),
      ).thenAnswer((_) async => response(tIpInfoJson, 200));

      final ipInfo = await repository.getIpInfo();
      expect(ipInfo.ip, '223.238.172.132');
      expect(ipInfo.city, 'Pune');
    });

    test('calls the correct endpoint exactly once ', () async {
      when(
        () => dio.get(any()),
      ).thenAnswer((_) async => response(tIpInfoJson, 200));
      await repository.getIpInfo();
      verify(() => dio.get('/json')).called(1);
      verifyNoMoreInteractions(dio);
    });
  });

  group('getIpInfo - error mapping', () {
    test('connection error becomes a no-internet Failure', () async {
      when(
        () => dio.get(any()),
      ).thenThrow(dioError(DioExceptionType.connectionError));

      expect(
        () => repository.getIpInfo(),
        throwsA(
          isA<Failure>().having(
            (f) => f.message,
            'message',
            'No internet connection',
          ),
        ),
      );
    });

    test('timeout becomes a no-internet Failure', () async {
      when(
        () => dio.get(any()),
      ).thenThrow(dioError(DioExceptionType.receiveTimeout));
      expect(() => repository.getIpInfo(), throwsA(isA<Failure>()));
    });

    test('500 becomes a server-error Failure carrying the code', () async {
      when(
        () => dio.get(any()),
      ).thenThrow(dioError(DioExceptionType.badResponse, status: 500));

      expect(
        () => repository.getIpInfo(),
        throwsA(
          isA<Failure>().having((f) => f.message, 'message', contains('500')),
        ),
      );
    });

    test('an unexpected exception never leaks past the repository', () async {
      when(() => dio.get(any())).thenThrow(FormatException('bad json'));

      expect(() => repository.getIpInfo(), throwsA(isA<Failure>()));

    });
  });
}
