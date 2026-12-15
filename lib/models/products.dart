class Product {
  final String name;
  final String category;
  final double price;
  final double oldPrice;
  final String imageUrl;
  final bool isFavorite;
  final String Description;

  const Product({
    required this.name,
    required this.category,
    required this.price,
    this.oldPrice = 0.0,
    required this.imageUrl,
    this.isFavorite = false,
    required this.Description,
  });
}

final List<Product> products = [
  const Product(
    name: 'Shoe',
    category: 'Men',
    price: 100.0,
    oldPrice: 120.0,
    imageUrl: 'assets/images/shoe.jpg',
    Description: 'This is a description of the product.',
  ),
  const Product(
    name: 'Laptop',
    category: 'Electronics',
    price: 80.0,
    isFavorite: true,
    imageUrl: 'assets/images/laptop.jpg',
    Description: 'This is a description of the product.',
  ),

  const Product(
    name: 'Jorden Shoe',
    category: 'Shoes',
    price: 70.0,
    oldPrice: 90.0,
    imageUrl: 'assets/images/shoe2.jpg',
    Description: 'This is a description of the product.',
  ),

  const Product(
    name: 'Puma Shoe',
    category: 'Shoes',
    price: 60.0,
    oldPrice: 70.0,
    imageUrl: 'assets/images/shoes2.jpg',
    Description: 'This is a description of the product.',
  ),

  const Product(
    name: 'Shoe',
    category: 'Men',
    price: 100.0,
    oldPrice: 120.0,
    imageUrl: 'assets/images/shoe.jpg',
    Description: 'This is a description of the product.',
  ),
  const Product(
    name: 'Laptop',
    category: 'Electronics',
    price: 80.0,
    imageUrl: 'assets/images/laptop.jpg',
    Description: 'This is a description of the product.',
  ),

  const Product(
    name: 'Jorden Shoe',
    category: 'Shoes',
    price: 70.0,
    oldPrice: 90.0,
    imageUrl: 'assets/images/shoe2.jpg',
    Description: 'This is a description of the product.',
  ),

  const Product(
    name: 'Puma Shoe',
    category: 'Shoes',
    isFavorite: true,
    price: 60.0,
    oldPrice: 70.0,
    imageUrl: 'assets/images/shoes2.jpg',
    Description: 'This is a description of the product.',
  ),

];