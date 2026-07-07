import '../models/qr_type.dart';

class QrParser {
  static QrType detect(String value) {
    if (value.startsWith('http://') || value.startsWith('https://')) {
      return QrType.url;
    }

    if (value.startsWith('WIFI:')) {
      return QrType.wifi;
    }

    if (value.startsWith('BEGIN:VCARD')) {
      return QrType.contact;
    }

    if (value.startsWith('mailto:')) {
      return QrType.email;
    }

    if (value.startsWith('tel:')) {
      return QrType.phone;
    }

    if (value.startsWith('smsto:')) {
      return QrType.sms;
    }

    return QrType.text;
  }
}