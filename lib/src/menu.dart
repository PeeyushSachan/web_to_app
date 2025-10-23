import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

enum _MenuOptions {
  navigationDelegate,
  //userAgent,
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

            // case _MenuOptions.userAgent :
            // final userAgent = await widget.controller.runJavaScriptReturningResult('navigator.userAgent');

            // if(!context.mounted) return;

            //    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            //   content: Text('$userAgent'),
            // ));   
        }
      },
      
      itemBuilder: (context) => [
        const PopupMenuItem<_MenuOptions>(
          value: _MenuOptions.navigationDelegate,
          child: Text('Navigate to YouTube'),
        ),

        //         const PopupMenuItem<_MenuOptions>(                // Add from here
        //   value: _MenuOptions.userAgent,
        //   child: Text('Show user-agent'),
        // ),  
      ],
      
      
      
      );
  }
}