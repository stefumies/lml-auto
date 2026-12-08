import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';

class LumoralWebView extends StatelessWidget {
  final String url;
  const LumoralWebView(this.url, {super.key});
  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).padding.bottom;

    return Stack(children: [
      Scaffold(
        appBar: lumoralAppBar(),
        body: Padding(
          padding: EdgeInsets.only(bottom: bottom),
          child: InAppWebView(
            initialUrlRequest: URLRequest(url: WebUri(url)),
          ),
        ),
      ),
    ]);
  }
}
