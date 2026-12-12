import 'package:flutter_demo_book/features/ip_info/domain/response_data.dart';

const tIpInfoJson = {
  "ip": "223.238.172.132",
  "city": "Pune",
  "region": "Maharashtra",
  "country": "IN",
  "loc": "18.5196,73.8554",
  "org": "AS45609 Bharti Airtel Ltd. AS for GPRS Service",
  "postal": "411001",
  "timezone": "Asia/Kolkata",
  "readme": "https://ipinfo.io/missingauth",
};

final tipInfo = ResponseData.fromJson(tIpInfoJson);
