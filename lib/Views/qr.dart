import 'package:flutter/material.dart';
import  'package:qr_flutter/qr_flutter.dart';

class QRView extends StatelessWidget {
  const QRView({super.key, required this.webside});
  final String webside;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Qr generado"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            QrImageView(
              data: webside,
              version: QrVersions.auto,
              gapless: false,
              size: 320,
              
              )
          ],
        
        ),


      ),
    );
  }
}