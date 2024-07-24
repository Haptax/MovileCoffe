import 'package:flutter/material.dart';
import 'package:hot_coffee/Models/comida.dart';
import 'package:hot_coffee/Views/home.dart';
import 'package:hot_coffee/Views/pedidos.dart'; 

class Carta extends StatefulWidget {
  const Carta({super.key});

  @override
  State<Carta> createState() => _CartaState();
}

class _CartaState extends State<Carta> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        appBar: AppBar(
          title: Text('CARTA'),
          backgroundColor: const Color.fromARGB(255, 255, 255, 255), // Cambiado a tu color personalizado
          elevation: 0,
          bottom: TabBar(
            labelColor: Color.fromARGB(255, 76, 175, 80),
            indicatorColor: Color.fromARGB(255, 76, 175, 80),
            indicatorSize: TabBarIndicatorSize.label,
            tabs: <Widget>[
              Tab(
                child: Padding(
                  padding: EdgeInsets.only(left: 5, right: 5),
                  child: Text("PLATOS"),
                ),
              ),
              Tab(
                child: Padding(
                  padding: EdgeInsets.only(left: 5, right: 5),
                  child: Text("BEBIDAS"),
                ),
              ),
              Tab(
                child: Padding(
                  padding: EdgeInsets.only(left: 5, right: 5),
                  child: Text("POSTRES"),
                ),
              ),
            ],
          ),
        ),
        drawer: menuLateral(),
        body: TabBarView(
          children: <Widget>[
            buildGridView(platos),
            buildGridView(bebidas),
            buildGridView(postres),
          ],
        ),
      ),
    );
  }

  Widget buildGridView(List<Comida> items) {
    return Container(
      padding: EdgeInsets.all(10),
      child: GridView.builder(
        itemCount: items.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8, // Ajusta este valor para cambiar la relación de aspecto
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Pedidos(comida: items[index]),
                ),
              );
            },
            child: Container(
              margin: EdgeInsets.all(1),
              padding: EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 155, 221, 157),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black,
                    blurRadius: 5,
                    offset: Offset(3, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10), // Bordes redondeados
                    child: Container(
                      width: double.infinity,
                      height: 150, // Tamaño predeterminado para las imágenes
                      child: Image.asset(
                        "assets/images/" + items[index].imagen,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    items[index].nombre,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 5),
                  ),
                  Text(items[index].descripcion),
                  Text("S/." + items[index].precio.toString())
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class menuLateral extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: <Widget>[
          UserAccountsDrawerHeader(
            accountName: Text("HOT COFFEE ☕"),
            decoration: BoxDecoration(color: Color.fromRGBO(87, 161, 80, 0.922)),
            accountEmail: null,
          ),
          InkWell(
            child: ListTile(
              title: Text("INICIO", style: TextStyle(color: Color.fromARGB(255, 55, 141, 55))),
              leading: Icon(Icons.home, color: Color.fromARGB(255, 55, 141, 55)),
            ),
            onTap: () {
              Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => home()));
            },
          ),
          InkWell(
            child: ListTile(
              title: Text("CARTA", style: TextStyle(color: Color.fromARGB(255, 55, 141, 55))),
              leading: Icon(Icons.airplay, color: Color.fromARGB(255, 55, 141, 55)),
            ),
            onTap: () {
              Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => home()));
            },
          ),
          InkWell(
            child: ListTile(
              title: Text("CARRITO", style: TextStyle(color: Color.fromARGB(255, 55, 141, 55))),
              leading: Icon(Icons.add_shopping_cart, color: Color.fromARGB(255, 55, 141, 55)),
            ),
            onTap: () {
              Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => home()));
            },
          ),
        ],
      ),
    );
  }
}
