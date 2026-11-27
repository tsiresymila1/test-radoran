import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Resets when its screen leaves the tree.
class UsernameNotifier extends Notifier<String> {
  @override
  String build() => '';

  void set(String value) => state = value;
}

final usernameProvider = NotifierProvider.autoDispose<UsernameNotifier, String>(UsernameNotifier.new);

/// Resets when its screen leaves the tree.
class PasswordNotifier extends Notifier<String> {
  @override
  String build() => '';

  void set(String value) => state = value;
}

final passwordProvider = NotifierProvider.autoDispose<PasswordNotifier, String>(PasswordNotifier.new);
