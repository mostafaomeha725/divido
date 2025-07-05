import 'package:divido/features/single_property/presentation/screens/widgets/property_screen_body.dart';
import 'package:flutter/material.dart';

class PropertyScreen extends StatelessWidget {
  const PropertyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white, body: PropertyScreenBody());
  }
}
