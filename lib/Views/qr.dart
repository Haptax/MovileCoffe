import 'dart:typed_data';

import 'package:flutter/material.dart';
import  'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';

class QRView extends StatelessWidget {
  QRView({super.key, required this.webside});
  final String webside;
  final ScreenshotController screenshotController=ScreenshotController();

  Future<void> capturaGuardadoImagen() async{
    final Uint8List? uint8list=await screenshotController.capture();
    if(uint8list!=null){
      final PermissionStatus status=await Permission.storage.request();
      if(status.isGranted){
        final result =await ImageGallerySaver.saveImage(uint8list);
        if(result['isSuccess']){
          print('Imagen guardada');
        } else{
        print('Permiso Denegado: ${result['error']}');
      }
    }
    }
  }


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
            Screenshot(controller: screenshotController,
            child: QrImageView(
              data: webside,
              version: QrVersions.auto,
              gapless: false,
              size: 320,
              )
            ),
            const SizedBox(height: 20.0),
            const Text('Scanea el codigo QR'),
            
            ElevatedButton(
              onPressed:() async {
                await capturaGuardadoImagen();
              },
              child: Text('Captura guardada'),
              )

          ],
        ),
      ),
    );
  }
}