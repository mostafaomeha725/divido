import 'package:flutter/material.dart';

import 'core/di/services_locator.dart';
import 'my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await ServicesLocator().init();


  runApp(MyApp());
}
