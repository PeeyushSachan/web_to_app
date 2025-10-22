import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class NavigationControls extends StatefulWidget {
  final WebViewController controller;
  const NavigationControls({required this.controller, super.key});

  @override
  _NavigationControlsState createState() => _NavigationControlsState();
}

class _NavigationControlsState extends State<NavigationControls> {
  @override
  Widget build(BuildContext context) {

   final messenger = ScaffoldMessenger.of(context);

    return GestureDetector(
      // 👉 Detect swipe gestures
      onHorizontalDragEnd: (details) async {
        // Right swipe → goBack()
        if (details.primaryVelocity! > 0) {
          if (await widget.controller.canGoBack()) {
            await widget.controller.goBack();
          } else {
            messenger.showSnackBar(
              const SnackBar(content: Text("No back history")),
            );
          }
        }

        // Left swipe → goForward()
        else if (details.primaryVelocity! < 0) {
          if (await widget.controller.canGoForward()) {
            await widget.controller.goForward();
          } else {
            messenger.showSnackBar(
              const SnackBar(content: Text("No forward history")),
            );
          }
        }
      },

child:  Row(
          children: [

            
            IconButton(

            
              onPressed: () async {
                final messager = ScaffoldMessenger.of(context);

                if (await widget.controller.canGoBack()) {
                  await widget.controller.goBack();
                } else {
                  messager.showSnackBar(
                    SnackBar(content: Text("No back history")),
                  );
                }
              },
              icon: Icon(Icons.arrow_back_ios),
            ),


                        IconButton(
              onPressed: () async {
                final messager = ScaffoldMessenger.of(context);

                if (await widget.controller.canGoForward()) {
                  await widget.controller.goForward();
                } else {
                  messager.showSnackBar(
                    SnackBar(content: Text("No back history")),
                  );
                }
              },
              icon: Icon(Icons.arrow_forward_ios),
            ),

            IconButton(onPressed: (){


              widget.controller.reload();
            }, icon: Icon(Icons.replay))
          ],
        ))
      ;

  }
}
