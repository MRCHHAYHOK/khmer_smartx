import 'package:flutter/material.dart';

import '../../shared/models/tool_item.dart';

class ToolData {
  ToolData._();

  static const List<ToolItem> tools = [
    ToolItem(
      id: 'qr',
      title: 'QR Scanner',
      subtitle: 'Scan QR instantly',
      icon: Icons.qr_code_scanner,
      route: '/qr',
      category: 'Scanner',
    ),
    ToolItem(
      id: 'pdf',
      title: 'PDF Tools',
      subtitle: 'Merge & Compress',
      icon: Icons.picture_as_pdf,
      route: '/pdf',
      category: 'Documents',
    ),
    ToolItem(
      id: 'image',
      title: 'Image Tools',
      subtitle: 'Compress Images',
      icon: Icons.image,
      route: '/image',
      category: 'Images',
    ),
    ToolItem(
      id: 'calendar',
      title: 'Khmer Calendar',
      subtitle: 'Khmer Holidays',
      icon: Icons.calendar_month,
      route: '/calendar',
      category: 'Utilities',
    ),
    ToolItem(
      id: 'currency',
      title: 'Currency',
      subtitle: 'Exchange Rates',
      icon: Icons.currency_exchange,
      route: '/currency',
      category: 'Finance',
    ),
    ToolItem(
      id: 'converter',
      title: 'Converter',
      subtitle: 'Unit Converter',
      icon: Icons.straighten,
      route: '/converter',
      category: 'Utilities',
    ),
  ];
}
