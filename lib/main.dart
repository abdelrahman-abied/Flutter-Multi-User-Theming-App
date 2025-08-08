import 'package:flutter/material.dart';
import 'package:flutter_user_theme_manager/app.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'; // For Riverpod and hooks

// 5. Main App
void main() {
  runApp(const ProviderScope(child: MyApp()));
}
