import 'package:divido/core/utils/safe_print.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebviewPayScreen extends StatefulWidget {
  const WebviewPayScreen({super.key, required this.redirectUrl});

  final String redirectUrl;

  @override
  State<WebviewPayScreen> createState() => _WebviewPayScreenState();
}

class _WebviewPayScreenState extends State<WebviewPayScreen> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {
            safePrint('onPageFinished: $url');
            if (!url.contains('divido')) return;

            controller
                .runJavaScriptReturningResult(
                  "document.documentElement.innerHTML",
                )
                .then((value) async {
                  safePrint('value: $value');
                  final html = value as String;
                  safePrint('=>=>=> ${html.contains("success")}');

                  safePrint(
                    '=>=>=> ${html.contains("\"success\":true")}',
                  );
                  if (html.contains("success")) {
                    final success =
                        html.contains("success") ||
                        html.contains("\"success\":true");
                    if (mounted) {
                      Navigator.pop(context, success);
                    }
                  }
                });
          },
          onHttpError: (HttpResponseError error) {
            safePrint('onHttpError: $error');
          },
          onWebResourceError: (WebResourceError error) {
            safePrint('onWebResourceError: $error');
          },
          onNavigationRequest: (NavigationRequest request) {
            // if (request.url.startsWith('https://www.youtube.com/')) {
            //   return NavigationDecision.prevent;
            // }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.redirectUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pay for Divido')),
      body: WebViewWidget(controller: controller),
    );
  }
}
