import 'package:flutter/material.dart';
import 'package:flutter_application_1/asosiy_page.dart';

class BookmarkedProducts {
  static final BookmarkedProducts _instance = BookmarkedProducts._internal();
  factory BookmarkedProducts() => _instance;

  BookmarkedProducts._internal();

  final List<Map<String, dynamic>> _products = [];

  List<Map<String, dynamic>> get products => _products;

  void addProduct(Map<String, dynamic> product) {
    // agar mavjud bo'lmasa qo'shish
    if (!_products.any((p) => p['title'] == product['title'])) {
      _products.add(product);
    }
  }

  void removeProduct(String title) {
    _products.removeWhere((p) => p['title'] == title);
  }
}

class ProductDetailPage extends StatefulWidget {
  final String title;
  final String price;
  final String imageUrl;

  const ProductDetailPage({
    Key? key,
    required this.title,
    required this.price,
    required this.imageUrl,
  }) : super(key: key);

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int quantity = 1;
  int selectedColorIndex = 0;

  bool isBookmarked = false;

  @override
  void initState() {
    super.initState();
    // Dastlab tekshirib olish (bookmarklar orasida bormi)
    final bookmarked = BookmarkedProducts().products;
    isBookmarked = bookmarked.any((p) => p['title'] == widget.title);
  }

  void toggleBookmark() {
    setState(() {
      isBookmarked = !isBookmarked;
      if (isBookmarked) {
        BookmarkedProducts().addProduct({
          "title": widget.title,
          "price": widget.price,
          "imageUrl": widget.imageUrl,
        });
      } else {
        BookmarkedProducts().removeProduct(widget.title);
      }
    });
  }

  final List<Color> colorOptions = [
    Colors.teal,
    Colors.brown,
    Colors.grey.shade300,
  ];

  void incrementQuantity() {
    setState(() {
      quantity++;
    });
  }

  void decrementQuantity() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });
    }
  }

  void addToCart() {
    // Mahsulot ma'lumotlarini yaratamiz
    final product = {
      'title': widget.title,
      'price': widget.price,
      'imageUrl': widget.imageUrl,
    };

    // Mahsulotni FavoriteProducts ro'yxatiga qo'shamiz
    FavoriteProducts().addProduct(product);

    // Foydalanuvchiga habar beramiz
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${widget.title} added to cart (x$quantity)"),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF9F9F9),
      body: SafeArea(
        child: Column(
          children: [
            // Rasm va rang tanlash qismi
            Expanded(
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: Container(
                      height: 250,
                      width: 250,
                      decoration: BoxDecoration(
                        color: colorOptions[selectedColorIndex],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Image.network(widget.imageUrl),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back_ios_new_rounded),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    top: 100,
                    child: Column(
                      children: List.generate(colorOptions.length, (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedColorIndex = index;
                            });
                          },
                          child: colorDot(
                            colorOptions[index],
                            index == selectedColorIndex,
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),

            // Pastki panel
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nomi va soni
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(Icons.remove),
                            onPressed: decrementQuantity,
                          ),
                          Text(
                            quantity.toString().padLeft(2, '0'),
                            style: const TextStyle(fontSize: 16),
                          ),
                          IconButton(
                            icon: Icon(Icons.add),
                            onPressed: incrementQuantity,
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Narx
                  Text(
                    widget.price,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff445D48),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Reyting
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 20),
                      const SizedBox(width: 5),
                      const Text(
                        "4.5",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        "(500 Reviews)",
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Tavsif
                  Text(
                    "Minimal modern sofa with elegant design and high-quality material. Ideal for any room decor.",
                    style: TextStyle(color: Colors.grey[700], fontSize: 14),
                  ),

                  const SizedBox(height: 20),

                  // Bookmark va Add to cart
                  Row(
                    children: [
                      GestureDetector(
                        onTap: toggleBookmark,
                        child: Container(
                          height: 48,
                          width: 48,
                          decoration: BoxDecoration(
                            color: const Color(0xffF3F3F3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            isBookmarked
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            color: isBookmarked ? Colors.black : Colors.grey,
                          ),
                        ),
                      ),

                      const SizedBox(width: 16),
                      Expanded(
                        child: GestureDetector(
                          onTap: addToCart,
                          child: Container(
                            height: 48,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Center(
                              child: Text(
                                "Add to cart",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget colorDot(Color color, bool isSelected) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? Colors.black : Colors.transparent,
          width: 2,
        ),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: CircleAvatar(radius: 10, backgroundColor: color),
    );
  }
}
