import 'qr_type.dart';

class QrResult {
  final String value;
  final DateTime scannedAt;
  final QrType type;

  const QrResult({
    required this.value,
    required this.scannedAt,
    required this.type,
  });
}