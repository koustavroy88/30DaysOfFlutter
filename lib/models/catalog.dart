class Item{
  final String id;
  final String name;
  final String desc;
  final int price;
  final String color;
  final String image;

  Item({required this.id, required this.name, required this.desc, required this.price, required  this.color, required this.image});

}

final products = [
  Item(
    id: "Codepur001",
    name: "iPhone 12 Pro",
    desc: "Apple iPhone 12th generation",
    price: 999,
    color: "#33505a",
    image:
        "https://m.media-amazon.com/images/I/71ZOtNdaZCL._SL1500_.jpg",
  ),
  Item(
    id: "Codepur002",
    name: "Pixel 5",
    desc: "Google Pixel phone 5th generation",
    price: 699,
    color: "#00ac51",
    image:
        "https://m.media-amazon.com/images/I/81-fNmQqlLL._SL1500_.jpg",
  ),
  Item(
    id: "Codepur003",
    name: "Laptop",
    desc: "Powerful laptop for work",
    price: 1299,
    color: "#e0bfae",
    image:
        "https://m.media-amazon.com/images/I/61aUBxqc5PL._SL1500_.jpg",
  ),
  Item(
    id: "Codepur004",
    name: "AirPods",
    desc: "Wireless earphones",
    price: 199,
    color: "#ffffff",
    image:
        "https://m.media-amazon.com/images/I/61SUj2aKoEL._SL1500_.jpg",
  ),
];