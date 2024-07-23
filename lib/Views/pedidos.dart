import 'package:flutter/material.dart';
import 'package:hot_coffee/Models/comida.dart';
import 'package:hot_coffee/Views/qr.dart';


class Pedidos extends StatefulWidget {
  final Comida comida;

  Pedidos({required this.comida});

  @override
  _PedidosState createState() => _PedidosState();
}

class _PedidosState extends State<Pedidos> {
  String selectedSugar = 'Normal';
  String selectedSize = 'Mediano';
  int quantity = 1;

  final List<String> sugarOptions = ['Sin Azúcar', 'Poca', 'Normal', 'Mucha'];
  final List<String> sizeOptions = ['Pequeño', 'Mediano', 'Grande'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pedido de ${widget.comida.nombre}'),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15.0),
                    child: Image.asset(
                      'assets/images/${widget.comida.imagen}',
                      width: 200,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  widget.comida.nombre,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  widget.comida.descripcion,
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 20),
                Text(
                  'Precio: \$${widget.comida.precio}', // Aquí se muestra el símbolo de dólar
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Cantidad de Azúcar',
                    border: OutlineInputBorder(),
                  ),
                  value: selectedSugar,
                  items: sugarOptions.map((String option) {
                    return DropdownMenuItem<String>(
                      value: option,
                      child: Text(option),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedSugar = newValue!;
                    });
                  },
                ),
                SizedBox(height: 20),
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Tamaño',
                    border: OutlineInputBorder(),
                  ),
                  value: selectedSize,
                  items: sizeOptions.map((String option) {
                    return DropdownMenuItem<String>(
                      value: option,
                      child: Text(option),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedSize = newValue!;
                    });
                  },
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'Cantidad: ',
                      style: TextStyle(fontSize: 16),
                    ),
                    IconButton(
                      icon: Icon(Icons.remove),
                      onPressed: () {
                        setState(() {
                          if (quantity > 1) {
                            quantity--;
                          }
                        });
                      },
                    ),
                    Text(
                      '$quantity',
                      style: TextStyle(fontSize: 16),
                    ),
                    IconButton(
                      icon: Icon(Icons.add),
                      onPressed: () {
                        setState(() {
                          quantity++;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {
                  final orderDetails = 'Producto: ${widget.comida.nombre}\n'
                      'Precio: \$${widget.comida.precio}\n'
                      'Cantidad de Azucar: $selectedSugar\n'
                      'Tamanio: $selectedSize\n'
                      'Cantidad: $quantity';
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QRView(webside: orderDetails),
                    ),
                  );
                },
                child: Icon(
                  Icons.shopping_cart,
                  color: Colors.black, // Hacer el ícono de color negro
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 53, 224, 110), // Cambiar el color del botón
                  padding: EdgeInsets.all(16), // Tamaño del botón
                  shape: CircleBorder(), // Forma circular del botón
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}





/*
import 'package:flutter/material.dart';
import 'package:hot_coffee/Models/comida.dart';


class Pedidos extends StatefulWidget {
  final Comida comida;

  Pedidos({required this.comida});

  @override
  _PedidosState createState() => _PedidosState();
}

class _PedidosState extends State<Pedidos> {
  String selectedSugar = 'Normal';
  String selectedSize = 'Mediano';
  int quantity = 1;

  final List<String> sugarOptions = ['Sin Azúcar', 'Poca', 'Normal', 'Mucha'];
  final List<String> sizeOptions = ['Pequeño', 'Mediano', 'Grande'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pedido de ${widget.comida.nombre}'),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15.0),
                    child: Image.asset(
                      'assets/images/${widget.comida.imagen}',
                      width: 200,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  widget.comida.nombre,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  widget.comida.descripcion,
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 20),
                Text(
                  'Precio: \$${widget.comida.precio}', // Aquí se muestra el símbolo de dólar
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Cantidad de Azúcar',
                    border: OutlineInputBorder(),
                  ),
                  value: selectedSugar,
                  items: sugarOptions.map((String option) {
                    return DropdownMenuItem<String>(
                      value: option,
                      child: Text(option),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedSugar = newValue!;
                    });
                  },
                ),
                SizedBox(height: 20),
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Tamaño',
                    border: OutlineInputBorder(),
                  ),
                  value: selectedSize,
                  items: sizeOptions.map((String option) {
                    return DropdownMenuItem<String>(
                      value: option,
                      child: Text(option),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedSize = newValue!;
                    });
                  },
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'Cantidad: ',
                      style: TextStyle(fontSize: 16),
                    ),
                    IconButton(
                      icon: Icon(Icons.remove),
                      onPressed: () {
                        setState(() {
                          if (quantity > 1) {
                            quantity--;
                          }
                        });
                      },
                    ),
                    Text(
                      '$quantity',
                      style: TextStyle(fontSize: 16),
                    ),
                    IconButton(
                      icon: Icon(Icons.add),
                      onPressed: () {
                        setState(() {
                          quantity++;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {
                  // Aquí puedes manejar la lógica del pedido
                },
                child: Icon(
                  Icons.shopping_cart,
                  color: Colors.black, // Hacer el ícono de color negro
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 53, 224, 110), // Cambiar el color del botón
                  padding: EdgeInsets.all(16), // Tamaño del botón
                  shape: CircleBorder(), // Forma circular del botón
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
*/
