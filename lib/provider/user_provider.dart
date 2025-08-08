import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../strategy/user_model.dart';
final userState = StateNotifierProvider<UserStateNotifier, User>(
  (ref) => UserStateNotifier(),
);

class UserStateNotifier extends StateNotifier<User> {
  UserStateNotifier() : super( User(type: UserType.basic));

  void updateUser(User user) {
    if (state.type != user.type) {
      state = user;
    }
  }
}
