class Comida {
  final int id;
  final String nombre;
  final double precio;
  final String imagen;
  final String descripcion;

  const Comida(
      {required this.id,
      required this.nombre,
      required this.precio,
      required this.imagen,
      required this.descripcion});
}

final platos = [
  new Comida(
      id: 1,
      nombre: "Desayuno Americano",
      precio: 5.50,
      imagen: "desayuno.jpg",
      descripcion: "Desayuno Deliii"),
  new Comida(
      id: 2,
      nombre: "Desayuno Buffet",
      precio: 7.00,
      imagen: "desayuno1.jpg",
      descripcion: "Desayuno Deliii"),
  new Comida(
      id: 3,
      nombre: "Desayuno Continetal",
      precio: 4.50,
      imagen: "desayuno2.jpg",
      descripcion: "Desayuno Deliii"),
  new Comida(
      id: 4,
      nombre: "Desayuno Ingles",
      precio: 5.00,
      imagen: "desayuno3.jpg",
      descripcion: "Desayuno Deliii")
];
final bebidas = [
  new Comida(
      id: 5,
      nombre: "Mocca",
      precio: 2.50,
      imagen: "cafe.jpeg",
      descripcion: "Cafe Deliii"),
  new Comida(
      id: 6,
      nombre: "Espresso",
      precio: 1.50,
      imagen: "cafe1.jpeg",
      descripcion: "Cafe Deliii"),
  new Comida(
      id: 7,
      nombre: "Capuccino",
      precio: 6.00,
      imagen: "cafe3.jpg",
      descripcion: "Cafe Deliii"),
  new Comida(
      id: 8,
      nombre: "Caffe Latte",
      precio: 3.50,
      imagen: "cafe4.jpg",
      descripcion: "cafe Deliii"),
  new Comida(
      id: 9,
      nombre: "MilkShake",
      precio: 2.80,
      imagen: "milkshake.jpeg",
      descripcion: "Cafe Deliii"),
  new Comida(
      id: 10,
      nombre: "Frappe",
      precio: 3.00,
      imagen: "cafe5.png",
      descripcion: "Cafe Deliii"),
];
final postres = [
  new Comida(
      id: 11,
      nombre: "Flan de Chocolate",
      precio: 2.50,
      imagen: "postre2.jpg",
      descripcion: "Postre Deliii"),
  new Comida(
      id: 12,
      nombre: "Patelillo",
      precio: 2.15,
      imagen: "pastelillo.jpeg",
      descripcion: "Postre Deliii"),
  new Comida(
      id: 13,
      nombre: "Postre de Maracuyá",
      precio: 2.00,
      imagen: "postre3.jpg",
      descripcion: "Postre Deliii"),
  new Comida(
      id: 14,
      nombre: "Cupcakes de Chocolate",
      precio: 2.75,
      imagen: "postre4.jpg",
      descripcion: "Postre Deliii"),
  new Comida(
      id: 14,
      nombre: "Crepe de Fresa",
      precio: 3.50,
      imagen: "postre5.jpg",
      descripcion: "Postre Deliii"),
  new Comida(
      id: 14,
      nombre: "Muffins de frutos rojos",
      precio: 4.00,
      imagen: "postre6.jpg",
      descripcion: "Postre Deliii"),
      
];
