import 'package:flutter_demo_book/features/ip_info/domain/response_data.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_data.dart';

void main() {
  group('IpInfo.fromJson', () {
    test('parse complete payload', () {
      final ipInfo = ResponseData.fromJson(tIpInfoJson);
      expect(ipInfo.ip, '223.238.172.132');
      expect(ipInfo.city, 'Pune');
      expect(ipInfo.region, 'Maharashtra');
      expect(ipInfo.country, 'IN');
    });

    test('defaults missing strings to empty strings', () {
      final ipInfo = ResponseData.fromJson({"ip": "223.238.172.132"});
      expect(ipInfo.ip, '223.238.172.132');
      expect(ipInfo.city, '');
      expect(ipInfo.region, '');
      expect(ipInfo.country, '');
    });

    test('survive explicit nulls', () {
      final ipInfo = ResponseData.fromJson({'ip': null, 'city': null});
      expect(ipInfo.city, '');
      expect(ipInfo.ip, '');
    });

    test('ignores unexpected extra fields', () {
      final ipInfo = ResponseData.fromJson({
        ...tIpInfoJson,
        'newFieldFromApi': 123,
      });
      expect(ipInfo.ip, '223.238.172.132');
    });
  });
}
