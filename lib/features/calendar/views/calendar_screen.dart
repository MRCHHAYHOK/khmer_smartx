import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.calendarTitle)),
      body: const Center(child: Text('Calendar Screen')),
    );
  }}
