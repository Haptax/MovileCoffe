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
      nombre: "Desayuno1",
      precio: 10.50,
      imagen: "desayuno.jpg",
      descripcion: "desayuno deliii"),
  new Comida(
      id: 2,
      nombre: "Desayuno2",
      precio: 10.50,
      imagen: "desayuno1.jpg",
      descripcion: "desayuno deliii"),
  new Comida(
      id: 3,
      nombre: "Desayuno3",
      precio: 10.50,
      imagen: "desayuno2.jpg",
      descripcion: "desayuno deliii"),
  new Comida(
      id: 4,
      nombre: "Desayuno4",
      precio: 10.50,
      imagen: "desayuno3.jpg",
      descripcion: "desayuno deliii")
];
final bebidas = [
  new Comida(
      id: 5,
      nombre: "Capuccino",
      precio: 10.50,
      imagen: "cafe.jpeg",
      descripcion: "Cafe deliii"),
  new Comida(
      id: 6,
      nombre: "cafe1",
      precio: 5.15,
      imagen: "cafe1.jpeg",
      descripcion: "cafe deliii"),
  new Comida(
      id: 7,
      nombre: "cafe3",
      precio: 5.15,
      imagen: "cafe3.jpg",
      descripcion: "cafe deliii"),
  new Comida(
      id: 8,
      nombre: "cafe4",
      precio: 5.15,
      imagen: "cafe4.jpg",
      descripcion: "cafe deliii"),
  new Comida(
      id: 9,
      nombre: "MilkShake",
      precio: 2.10,
      imagen: "milkshake.jpeg",
      descripcion: "milkshake deliii"),
];
final postres = [
  new Comida(
      id: 10,
      nombre: "postre2",
      precio: 10.50,
      imagen: "postre2.jpg",
      descripcion: "postre deliii"),
  new Comida(
      id: 11,
      nombre: "Patelillo",
      precio: 5.15,
      imagen: "pastelillo.jpeg",
      descripcion: "pastelillo deliii"),
  new Comida(
      id: 12,
      nombre: "postre3",
      precio: 10.50,
      imagen: "postre3.jpg",
      descripcion: "postre deliii"),
  new Comida(
      id: 13,
      nombre: "postre4",
      precio: 10.50,
      imagen: "postre4.jpg",
      descripcion: "postre deliii"),
];
