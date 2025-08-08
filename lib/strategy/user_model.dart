// 1. User Model

import 'package:flutter_user_theme_manager/strategy/feature.dart';

enum UserType {
  basic('Basic'),
  premium('Premium'),
  admin('Admin');

  const UserType(this.name);
  final String name;
}

class User {
  final UserType type;
  final Feature feature;

  User({this.type = UserType.basic,  this.feature = const BasicFeature()});

  // Factory constructor to create a User from a map (e.g., from JSON)
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      type: map['type'] ?? UserType.basic, // Default to 'Basic' if not present
      feature: map['feature'] ?? const BasicFeature(), // Default to BasicFeature if not present
    );
  }

  Map<String, dynamic> toMap() {
    return {'type': type};
  }

  // Copywith(),
  User copyWith({UserType? type, String? themePreference, Feature? feature}) {
    return User(
      type: type ?? this.type,
      feature: feature ?? this.feature,
    );
  }
}

class UserFactory {
  static User createUser(User user) {
    switch (user.type) {
      case UserType.basic:
        return user.copyWith(feature: BasicFeature()); // Or a more specialized basic user class
      case UserType.premium:
        return user.copyWith(feature: AdvancedFeature());
      case UserType.admin:
        return user.copyWith(feature: AdminFeature());
    }
  }
}
