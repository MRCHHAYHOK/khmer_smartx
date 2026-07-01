import 'package:flutter/material.dart';

import 'router.dart';
import 'theme.dart';

class KhmerSmartXApp extends StatelessWidget {
  const KhmerSmartXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'KhmerSmartX',
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}
