import 'package:flutter/material.dart';
import 'package:web_to_app/navigation_controls.dart';
import 'package:web_to_app/src/menu.dart';
import 'package:web_to_app/src/web_view_stack.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  runApp(
    MaterialApp(
      theme: ThemeData(useMaterial3: true),
      home: WebViewApp()
    ),
  );
}

class WebViewApp extends StatefulWidget {
 WebViewApp({Key? key}) : super(key: key);

  @override
  _WebViewAppState createState() => _WebViewAppState();
}

class _WebViewAppState extends State<WebViewApp> {
  late WebViewController controller;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = WebViewController()
      ..loadRequest(Uri.parse('https://flutter.dev'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
    
       actions: [
        NavigationControls(controller: controller),
        Menu(controller: controller)
       ]
      ),
      body: WebViewStack(controller: controller)
    
    
    );
  }
}
