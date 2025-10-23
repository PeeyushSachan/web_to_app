import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewStack extends StatefulWidget {
  final WebViewController controller;

  const WebViewStack({required this.controller, super.key});

  @override
  _WebViewStackState createState() => _WebViewStackState();
}

class _WebViewStackState extends State<WebViewStack> {
  var laodingPercentage = 0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    widget.controller..setNavigationDelegate(               // .. is used here
      NavigationDelegate(
        onPageStarted: (url) {
          setState(() {
            laodingPercentage = 0;
          });
        },

        onProgress: (progress) {
          setState(() {
            laodingPercentage = progress;
          });
        },

        onPageFinished: (url) {
          laodingPercentage = 100;
        },


        // Add from here...
        onNavigationRequest: (navigation) {
          final host = Uri.parse(navigation.url).host;
          if (host.contains('youtubedf.com')) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Blocking navigation to $host',
                ),
              ),
            );
            return NavigationDecision.prevent;
          }
          return NavigationDecision.navigate;
        },
        // ...to here.
      ),
    )..setJavaScriptMode(JavaScriptMode.unrestricted)..addJavaScriptChannel('SnackBar', onMessageReceived: (message){

ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message.message)));

    });
  }

  @override
  Widget build(BuildContext context) {
    return 
     Stack(
        children: [
          WebViewWidget(controller: widget.controller),

          if (laodingPercentage < 100)
            Positioned.fill(
              child: Center(
                child: CircularProgressIndicator(
                  value: laodingPercentage / 100.0,
                ),
              ),
            ),
        ],

    );
  }
}
