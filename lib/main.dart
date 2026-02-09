import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/app_state.dart';
import 'pages/main_nav_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppState(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '流利说英语',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // 自定义主题颜色，匹配 React 原型中的 Primary Blue
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF007AFF),
          primary: const Color(0xFF007AFF),
        ),
        // 全局背景色
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        // 定制字体，Material 3 默认已经很接近现代设计
        fontFamily: 'Inter',
      ),
      home: const MainNavPage(),
    );
  }
}
