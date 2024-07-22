import 'package:flutter/material.dart';

class Pedido {
  final int id;
  final String cliente;
  final List<Producto> productos;
  final double total;

  Pedido({required this.id, required this.cliente, required this.productos, required this.total});

  @override
  String toString() {
    return 'Pedido{id: $id, cliente: $cliente, productos: $productos, total: $total}';
  }
}

class Producto {
  final String nombre;
  final double precio;

  Producto({required this.nombre, required this.precio});

  @override
  String toString() {
    return 'Producto{nombre: $nombre, precio: $precio}';
  }
}
