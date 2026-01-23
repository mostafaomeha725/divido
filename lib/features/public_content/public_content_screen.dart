import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/network/network_service.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/utils/easy_loading.dart';
import 'package:divido/core/widgets/default_app_bar.dart';
import 'package:flutter/material.dart';

class PublicContentScreen extends StatefulWidget {
  const PublicContentScreen({super.key, required this.title});
  final String title;

  @override
  State<PublicContentScreen> createState() =>
      _PublicContentScreenState();
}

class _PublicContentScreenState extends State<PublicContentScreen> {
  final NetworkService networkService = sl<NetworkService>();

  String content = '';

  Future<String> getEndPoint() async {
    if (widget.title == 'About Divido') {
      return 'about-us';
    }
    if (widget.title == 'How Divido Works') {
      return 'how-divido-works';
    }
    if (widget.title == 'Help & Support') {
      return 'help-support';
    }
    if (widget.title == 'Privacy Policy.') {
      return 'privacy-policy';
    }
    if (widget.title == 'Terms & Conditions') {
      return 'terms';
    }

    return '';
  }

  void getPublicContent() async {
    showLoading();

    String endPoint = await getEndPoint();

    final response = await networkService.getData(endPoint: endPoint);

    hideLoading();

    response.fold(
      (failure) {
        showError(failure.message);
      },
      (response) {
        content = response['data']['content'];
        setState(() {});
      },
    );
  }

  @override
  void initState() {
    super.initState();
    getPublicContent();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: widget.title),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(children: [Text(content, style: font18w500)]),
      ),
    );
  }
}
