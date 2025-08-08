import 'package:flutter/material.dart';
import 'package:flutter_user_theme_manager/strategy/feature.dart';
import 'package:flutter_user_theme_manager/strategy/user_model.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'provider/user_provider.dart'; // For Riverpod and hooks

class MyHomePage extends HookConsumerWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userState);
    return Scaffold(
      appBar: AppBar(title: Text('${user.type.name} User')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Welcome, ${user.type}!', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ref
                    .read(userState.notifier)
                    .updateUser(UserFactory.createUser(User(type: UserType.basic, feature: const BasicFeature())));
              },
              child: const Text('Login as Regular'),
            ),
            ElevatedButton(
              onPressed: () {
                ref
                    .read(userState.notifier)
                    .updateUser(UserFactory.createUser(User(type: UserType.premium, feature: const AdvancedFeature())));
              },
              child: const Text('Login as Premium'),
            ),
            ElevatedButton(
              onPressed: () {
                ref
                    .read(userState.notifier)
                    .updateUser(UserFactory.createUser(User(type: UserType.admin, feature: const AdminFeature())));
              },
              child: const Text('Login as Admin'),
            ),
          ],
        ),
      ),
    );
  }
}
