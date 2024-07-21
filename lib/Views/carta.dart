import 'package:flutter/material.dart';
import 'package:hot_coffee/Models/comida.dart';
import 'package:hot_coffee/Views/home.dart';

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
        backgroundColor: Colors.amber,
        appBar: AppBar(
          title: Text('CARTA'),
          backgroundColor: Colors.amber,
          elevation: 0,
          bottom: TabBar(
              labelColor: Colors.red,
              indicatorColor: Colors.red,
              indicatorSize: TabBarIndicatorSize.label,
              tabs: <Widget>[
                new Tab(
                  child: Padding(
                    padding: EdgeInsets.only(left: 5, right: 5),
                    child: Text("PLATOS"),
                  ),
                ),
                new Tab(
                  child: Padding(
                    padding: EdgeInsets.only(left: 5, right: 5),
                    child: Text("BEBIDAS"),
                  ),
                ),
                new Tab(
                  child: Padding(
                    padding: EdgeInsets.only(left: 5, right: 5),
                    child: Text("POSTRES"),
                  ),
                )
              ]),
        ),
        drawer: menuLateral(),
        body: TabBarView(
          children: <Widget>[
            Container(
              padding: EdgeInsets.all(10),
              child: GridView.builder(
                  itemCount: platos.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: MediaQuery.of(context).size.width /
                          (MediaQuery.of(context).size.height / 1.1),
                      crossAxisSpacing: 10,
                      mainAxisExtent: 200),
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.all(5),
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                                color: Color(0x000005cc),
                                blurRadius: 30,
                                offset: Offset(10, 10))
                          ]),
                      child: Column(
                        children: <Widget>[
                          Image.asset("assets/images/" + platos[index].imagen),
                          Text(
                            platos[index].nombre,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Padding(padding: EdgeInsets.only(top: 20)),
                          Text(platos[index].nombre),
                          Text("S/." + platos[index].precio.toString())
                        ],
                      ),
                    );
                  }),
            ),
            Container(
              padding: EdgeInsets.all(10),
              child: GridView.builder(
                  itemCount: platos.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: MediaQuery.of(context).size.width /
                          (MediaQuery.of(context).size.height / 1.1),
                      crossAxisSpacing: 10,
                      mainAxisExtent: 200),
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.all(5),
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                                color: Color(0x000005cc),
                                blurRadius: 30,
                                offset: Offset(10, 10))
                          ]),
                      child: Column(
                        children: <Widget>[
                          Image.asset("assets/images/" + bebidas[index].imagen),
                          Text(
                            bebidas[index].nombre,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Padding(padding: EdgeInsets.only(top: 20)),
                          Text(bebidas[index].nombre),
                          Text("S/." + bebidas[index].precio.toString())
                        ],
                      ),
                    );
                  }),
            ),
            Container(
              padding: EdgeInsets.all(10),
              child: GridView.builder(
                  itemCount: platos.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: MediaQuery.of(context).size.width /
                          (MediaQuery.of(context).size.height / 1.1),
                      crossAxisSpacing: 10,
                      mainAxisExtent: 200),
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.all(5),
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                                color: Color(0x000005cc),
                                blurRadius: 30,
                                offset: Offset(10, 10))
                          ]),
                      child: Column(
                        children: <Widget>[
                          Image.asset("assets/images/" + postres[index].imagen),
                          Text(
                            postres[index].nombre,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Padding(padding: EdgeInsets.only(top: 20)),
                          Text(postres[index].nombre),
                          Text("S/." + postres[index].precio.toString())
                        ],
                      ),
                    );
                  }),
            )
          ],
        ),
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
            accountName: Text("Hot Coffee"),
            decoration: BoxDecoration(color: Colors.amber),
            accountEmail: null,
          ),
          InkWell(
            child: ListTile(
              title: Text(
                "INICIO",
                style: TextStyle(color: Colors.amberAccent),
              ),
              leading: Icon(
                Icons.home,
                color: Colors.amber,
              ),
            ),
            onTap: () {
              Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (BuildContext) => home()));
            },
          ),
          InkWell(
            child: ListTile(
              title: Text(
                "CARTA",
                style: TextStyle(color: Colors.amberAccent),
              ),
              leading: Icon(
                Icons.airplay,
                color: Colors.amber,
              ),
            ),
            onTap: () {
              Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (BuildContext) => home()));
            },
          ),
          InkWell(
            child: ListTile(
              title: Text(
                "CARRITO",
                style: TextStyle(color: Colors.amberAccent),
              ),
              leading: Icon(
                Icons.add_shopping_cart,
                color: Colors.amber,
              ),
            ),
            onTap: () {
              Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (BuildContext) => home()));
            },
          )
        ],
      ),
    );
  }
}
