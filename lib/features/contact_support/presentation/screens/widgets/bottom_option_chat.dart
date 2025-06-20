import 'package:divido/features/contact_support/presentation/screens/widgets/select_option_chat.dart';
import 'package:divido/features/contact_support/presentation/screens/widgets/write_message_chat.dart';
import 'package:flutter/material.dart';

class BottomOptionChat extends StatefulWidget {
  const BottomOptionChat({super.key});

  @override
  State<BottomOptionChat> createState() => _BottomOptionChatState();
}

class _BottomOptionChatState extends State<BottomOptionChat> {
  int selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(children: [SelectOptionChat(), WriteMessageChat()]),
    );
  }
}
