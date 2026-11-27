import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'persistence.dart';

class AuthNotifier extends Notifier<bool> {
  @override
  bool build() => Persistence.readBool('state.auth', false);

  void set(bool value) {
    state = value;
    Persistence.write('state.auth', value);
  }
}

final authProvider = NotifierProvider<AuthNotifier, bool>(AuthNotifier.new);
