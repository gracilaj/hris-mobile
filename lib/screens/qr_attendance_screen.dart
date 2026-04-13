import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../services/attendance_api.dart';

/// Scan a site or employee QR and send payload to [AttendanceApi].
class QrAttendanceScreen extends StatefulWidget {
  const QrAttendanceScreen({
    super.key,
    required this.authToken,
  });

  final String authToken;

  @override
  State<QrAttendanceScreen> createState() => _QrAttendanceScreenState();
}

class _QrAttendanceScreenState extends State<QrAttendanceScreen> {
  final _api = AttendanceApi();
  String? _lastResult;
  String? _error;
  bool _sending = false;

  Future<void> _onDetect(BarcodeCapture capture) async {
    final barcodes = capture.barcodes;
    if (barcodes.isEmpty) return;
    final raw = barcodes.first.rawValue;
    if (raw == null || raw.isEmpty || _sending) return;

    setState(() {
      _sending = true;
      _error = null;
    });

    try {
      final res = await _api.logAttendance(
        token: widget.authToken,
        qrPayload: raw,
        logType: 'IN',
      );
      final data = res['data'];
      if (data is Map) {
        setState(() {
          _lastResult = data['logged_at']?.toString() ?? res.toString();
        });
      } else {
        setState(() => _lastResult = res.toString());
      }
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) {
        setState(() => _sending = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('QR attendance'),
        backgroundColor: const Color(0xFF047857),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: MobileScanner(
              onDetect: _onDetect,
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.grey.shade100,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_sending)
                  const LinearProgressIndicator(minHeight: 2),
                if (_lastResult != null)
                  Text(
                    'Last log: $_lastResult',
                    style: const TextStyle(fontSize: 12),
                  ),
                if (_error != null)
                  Text(
                    _error!,
                    style: const TextStyle(fontSize: 12, color: Colors.red),
                  ),
                if (_lastResult == null && _error == null && !_sending)
                  const Text(
                    'Point the camera at a QR code from your HRIS kiosk or badge.',
                    style: TextStyle(fontSize: 12),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
