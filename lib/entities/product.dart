class Product {
  final int id;
  final String name;
  final String weight;
  final double price;
  final String image;
  final String category;

  Product({
        required this.id,
    required this.name,
    required this.weight,
    required this.price,
    required this.image,
    required this.category,
  });
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, required this.quantity});
}