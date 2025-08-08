import 'package:flutter/material.dart';
import 'package:flutter_user_theme_manager/home_page.dart';
import 'package:flutter_user_theme_manager/provider/user_provider.dart';
import 'package:flutter_user_theme_manager/strategy/user_model.dart';
import 'package:flutter_user_theme_manager/theme.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'; // For Riverpod and hooks

// 4. User Provider (Riverpod)

class MyApp extends HookConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userState);
    return MaterialApp(title: 'Themed App', theme: getTheme(user), home: const MyHomePage());
  }
}

