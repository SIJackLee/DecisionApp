import 'package:flutter/material.dart';

import 'app_router.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const DecisionApp());
}

class DecisionApp extends StatelessWidget {
  const DecisionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      routerConfig: createRouter(),
    );
  }
}
