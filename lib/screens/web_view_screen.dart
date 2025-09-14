import 'package:flutter/material.dart';
import 'package:news_mec/models/textstyle_model.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewScreen extends StatelessWidget {
  const WebViewScreen({super.key, required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    final WebViewController control = WebViewController()
      ..loadRequest(Uri.parse(url));
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('Web View', style: style()),
      ),
      body: WebViewWidget(controller: control),
    );
  }
}
