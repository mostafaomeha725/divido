import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

import 'core/di/services_locator.dart';
import 'my_app.dart';

late List<CameraDescription> cameras;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  cameras = await availableCameras();

  await ServicesLocator().init();

  runApp(MyApp());
}
