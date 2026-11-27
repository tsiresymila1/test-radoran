import 'package:flutter/material.dart';

import 'app.dart';
import 'shared/state/persistence.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Persistence.load();
  runApp(const App());
}
