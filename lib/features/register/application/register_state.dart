import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Resets when its screen leaves the tree.
class UsernameCopyNotifier extends Notifier<String> {
  @override
  String build() => '';

  void set(String value) => state = value;
}

final usernameCopyProvider = NotifierProvider.autoDispose<UsernameCopyNotifier, String>(UsernameCopyNotifier.new);

/// Resets when its screen leaves the tree.
class PasswordCopyNotifier extends Notifier<String> {
  @override
  String build() => '';

  void set(String value) => state = value;
}

final passwordCopyProvider = NotifierProvider.autoDispose<PasswordCopyNotifier, String>(PasswordCopyNotifier.new);
