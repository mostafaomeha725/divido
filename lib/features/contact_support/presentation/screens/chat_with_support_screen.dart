import 'package:divido/features/contact_support/presentation/screens/widgets/chat_with_support_screen_body.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/appbar_profile.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';

class ChatWithSupportScreen extends StatelessWidget {
  const ChatWithSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: AppbarProfile(istrue: false, text: S().chatWithUs),
      ),
      body: const SafeArea(child: ChatWithSupportScreenBody()),
    );
  }
}
