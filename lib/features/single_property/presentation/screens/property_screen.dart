import 'package:divido/features/single_property/presentation/widgets/property_screen_body.dart';
import 'package:flutter/material.dart';

class PropertyScreen extends StatelessWidget {
  const PropertyScreen({super.key, required this.propertyId});
  final String propertyId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PropertyScreenBody(propertyId: propertyId),
    );
  }
}
