import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewStack extends StatefulWidget {
  const WebViewStack({ Key? key }) : super(key: key);

  @override
  _WebViewStackState createState() => _WebViewStackState();
}

class _WebViewStackState extends State<WebViewStack> {

var loadingPercentage =0;
  late WebViewController webViewControllerstac;

@override
  void initState() {
    // TODO: implement initState
    super.initState();

webViewControllerstac =WebViewController()..setNavigationDelegate(

  NavigationDelegate(

    onPageStarted: (url) {


      setState(() {

          loadingPercentage=0;
        
      });
    



      
    },

    onProgress: (progress) {
      

      setState(() {
        

        loadingPercentage =progress;
      });
    },


    onPageFinished:(url) {
      

      setState(() {
        
        loadingPercentage =100;
      });
    },
  )



)..loadRequest(Uri.parse('https://techfoon.com'));

  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
      
      
        children: [
      
      
      WebViewWidget(controller: webViewControllerstac),
      
      if(loadingPercentage<100)

      Positioned.fill(child: Container(
     
        
        child: Center(child: CircularProgressIndicator(value: loadingPercentage/100.0,))))
      
      
      
      
        ],
      ),
    );
  }
}