import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/group_action_list.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/message_share.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/single_action_list.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/source_share.dart';
import 'package:flutter/material.dart';

class IOSShareSheet extends StatelessWidget {
  const IOSShareSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      builder: (_, controller) => SingleChildScrollView(
        controller: controller,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header (Divido + Close Button)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      AppSVG(assetName: Assets.dividoShare),
                      const SizedBox(width: 16),
                      const AppText('Divido'),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey[200],
                    ),
                    child: const Icon(
                      Icons.close,
                      size: 18,
                      color: Color(0x993C3C43),
                    ),
                  ),
                ],
              ),
            ),

            const Divider(color: Color(0x57545456)),
            SizedBox(height: 16),

            // Horizontal Contacts List (SourceShare)
            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: const [
                  MessageShare(
                    assetName: Assets.messageShare,
                    text: 'Sandy Wilder Cheng',
                  ),
                  MessageShare(
                    assetName: Assets.messageShare,
                    text: 'Kevin Leong',
                  ),
                  MessageShare(
                    assetName: Assets.messageShare,
                    text: 'Sandy and Kevin',
                  ),
                  MessageShare(
                    assetName: Assets.messageShare,
                    text: 'Juliana Mejia',
                  ),
                  MessageShare(
                    assetName: Assets.messageShare,
                    text: 'Greg Apo',
                  ),
                ],
              ),
            ),

            //  const SizedBox(height: 12),
            const SizedBox(height: 8),

            // Divider
            const Divider(color: Color(0x57545456)),
            const SizedBox(height: 12),

            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 2),
                children: const [
                  SourceShare(assetName: Assets.airdrop, text: 'AirDrop'),
                  SourceShare(
                    assetName: Assets.messageshareicon,
                    text: 'Messages',
                  ),
                  SourceShare(assetName: Assets.mail, text: 'Mail'),
                  SourceShare(assetName: Assets.noteshare, text: 'Notes'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            SingleActionList(text: 'Copy', assetName: Assets.copy),
            SizedBox(height: 12),
            GroupActionList(),
          ],
        ),
      ),
    );
  }
}
