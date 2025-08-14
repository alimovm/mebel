class FavoriteProducts {
  static final FavoriteProducts _instance = FavoriteProducts._internal();
  factory FavoriteProducts() => _instance;
  FavoriteProducts._internal();

  final List<Map<String, dynamic>> products = [];

  void addProduct(Map<String, dynamic> product) {
    if (!products.any((p) => p['title'] == product['title'])) {
      products.add(product);
    }
  }
}
