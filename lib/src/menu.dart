import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

enum _MenuOptions {
  navigationDelegate,
userAgent,
JavaScriptChannel,
}

class Menu extends StatefulWidget {

  final WebViewController controller;
  const Menu({ required this.controller , super.key});

  @override
  _MenuState createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      onSelected: (value) async {
        switch (value) {
          case _MenuOptions.navigationDelegate:
            await  widget.controller.loadRequest(Uri.parse('https://youtube.com'));

            case _MenuOptions.userAgent :
            final userAgent = await widget.controller.runJavaScriptReturningResult('navigator.userAgent');

            if(!context.mounted) return;

               ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text('$userAgent'),
            ));  


                      case _MenuOptions.JavaScriptChannel:            // Add from here
            await widget.controller.runJavaScript('''
var req = new XMLHttpRequest();
req.open('GET', "https://api.ipify.org/?format=json");
req.onload = function() {
  if (req.status == 200) {
    let response = JSON.parse(req.responseText);
    SnackBar.postMessage("IP Address: " + response.ip);
  } else {
    SnackBar.postMessage("Error: " + req.status);
  }
}
req.send();''');                                          // To here. 
        }
      },
      
      itemBuilder: (context) => [
        const PopupMenuItem<_MenuOptions>(
          value: _MenuOptions.navigationDelegate,
          child: Text('Navigate to YouTube'),
        ),

                const PopupMenuItem<_MenuOptions>(                // Add from here
          value: _MenuOptions.userAgent,
          child: Text('Show user-agent'),
        ), 

              const PopupMenuItem<_MenuOptions>(                // Add from here
          value: _MenuOptions.JavaScriptChannel,
          child: Text('Lookup IP Address'),
        ),  
      ],
      
      
      
      );
  }
}