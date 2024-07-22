import 'package:flutter/material.dart';

class OrderDetails extends StatelessWidget {
  final String pedido;

  OrderDetails({required this.pedido});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalle del Pedido'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Detalles del pedido:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              pedido,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}