import 'package:flutter/material.dart';
import 'package:hot_coffee/Models/comida.dart'; // Asegúrate de importar la clase Comida

class Pedidos extends StatelessWidget {
  final Comida comida;

  Pedidos({required this.comida});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pedido de ${comida.nombre}'),
      ),
      body: Center(
        child: Text('Detalle del pedido para ${comida.nombre}'),
      ),
    );
  }
}
