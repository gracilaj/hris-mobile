import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';

class AttendanceApi {
  AttendanceApi({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<Map<String, dynamic>> logAttendance({
    required String token,
    required String qrPayload,
    double? lat,
    double? lng,
    String logType = 'IN',
  }) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/attendance/log');
    final res = await _client.post(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'qr_payload': qrPayload,
        'log_type': logType,
        if (lat != null) 'lat': lat,
        if (lng != null) 'lng': lng,
      }),
    );
    final body = jsonDecode(res.body) as Map<String, dynamic>;
    if (res.statusCode >= 200 && res.statusCode < 300) {
      return body;
    }
    throw AttendanceApiException(
      status: res.statusCode,
      message: body['message']?.toString() ?? res.body,
    );
  }
}

class AttendanceApiException implements Exception {
  AttendanceApiException({required this.status, required this.message});

  final int status;
  final String message;

  @override
  String toString() => 'AttendanceApiException($status): $message';
}
