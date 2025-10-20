import 'package:flutter/material.dart';
import 'package:web_to_app/web_view_stack.dart';
import 'package:webview_flutter/webview_flutter.dart';


void main(){


  runApp(
    MaterialApp(
      theme: ThemeData(useMaterial3: true),
      home: const WebViewStack(),
    ),
  );
}


class WebViewApp extends StatefulWidget {
  const WebViewApp({ Key? key }) : super(key: key);

  @override
  _WebViewAppState createState() => _WebViewAppState();
}

class _WebViewAppState extends State<WebViewApp> {
late  WebViewController controller;

@override
  void initState() {
    // TODO: implement initState
    super.initState();
   controller = WebViewController()..loadRequest(Uri.parse('https://flutter.dev'));
    
  }

  @override
  Widget build(BuildContext context) {
    return 
    SafeArea(
      child: Scaffold(
        body:WebViewWidget(controller: controller) , 
      ),
    );
  }
}

