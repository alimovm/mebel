import 'package:flutter/material.dart';
import 'ikkinchi_oyna.dart';

int tanlangan = 0;

class AsosiyPage extends StatefulWidget {
  const AsosiyPage({super.key});

  @override
  State<AsosiyPage> createState() => _AsosiyPageState();
}

int selectedBottomIndex = 0;

class _AsosiyPageState extends State<AsosiyPage> {
  TextEditingController controller = TextEditingController();

  int selectedCategoryIndex = 0;

  int selectedCategoryIndex1 = 0;

  final List<Map<String, dynamic>> categories = [
    {"icon": Icons.star_border_rounded, "label": "Popular"},
    {"icon": Icons.chair_alt_rounded, "label": "Chairs"},
    {"icon": Icons.table_restaurant_rounded, "label": "Tables"},
    {"icon": Icons.chair_rounded, "label": "Sofas"},
    {"icon": Icons.bed_rounded, "label": "Beds"},
  ];

  final List<Map<String, dynamic>> products = [
    {
      "image":
          "https://i.ibb.co/xq4jW27s/6d0cc921e9a55c64776b5dc785c59a45e62adebb-1.png",
      "title": "Royal Palm Sofa",
      "price": "\$50.18",
      "category": "Sofas",
    },
    {
      "image":
          "https://i.ibb.co/PztkvFgw/b65296f16a8de4381e1b45f944bb34cfaed5ec34-1.png",
      "title": "Leatherette Sofa",
      "price": "\$30.99",
      "category": "Sofas",
    },
    {
      "image":
          "https://i.ibb.co/ZzNvwH6L/b3b60b5a3508992b7ec06e99ee9dfd787abdb2aa-1.png",
      "title": "Modern Sofa",
      "price": "\$45.99",
      "category": "Sofas",
    },
    {
      "image":
          "https://i.ibb.co/d01RSZ41/a3853f3060b5e9531ecd6db2bfa9e117119fcff7.png",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/Rk8RKDNt/images-2.jpg",
      "title": "Royal Palm Chairs",
      "price": "\$45.18",
      "category": "Chairs",
    },
    {
      "image": "https://i.ibb.co/WbQY3qS/images-1.jpg",
      "title": "Leatherette Sofa",
      "price": "\$30.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/PshVRNH8/images-6.jpg",
      "title": "Modern Sofa",
      "price": "\$45.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/3yD3BZ9p/6.jpg",
      "title": "Leatherette Chairs",
      "price": "\$20.99",
      "category": "Chairs",
    },
    {
      "image": "https://i.ibb.co/2YSTMdZz/1.jpg",
      "title": "Royal Palm Chairs",
      "price": "\$50.18",
      "category": "Chairs",
    },
    {
      "image": "https://i.ibb.co/PSY6qRn/8.jpg",
      "title": "Leatherette Sofa",
      "price": "\$30.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/hFjPSYWN/7.jpg",
      "title": "Modern Sofa",
      "price": "\$45.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/GfrGpTVx/4.jpg",
      "title": "Leatherette Chairs",
      "price": "\$20.99",
      "category": "Chairs",
    },
    {
      "image": "https://i.ibb.co/JWG59M0N/images.jpg",
      "title": "Royal Palm Sofa",
      "price": "\$50.18",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/JwRyyP35/3.jpg",
      "title": "Leatherette Chairs",
      "price": "\$30.99",
      "category": "Chairs",
    },
    {
      "image": "https://i.ibb.co/8Lc8dkxb/images-1.jpg",
      "title": "Modern Chairs",
      "price": "\$45.99",
      "category": "Chairs",
    },
    {
      "image": "https://i.ibb.co/CK8h3y8r/9.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/YB1jHXWS/images-5.jpg",
      "title": "Royal Palm Sofa",
      "price": "\$50.18",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/Kjrny7w6/1.jpg",
      "title": "Leatherette Chairs",
      "price": "\$30.99",
      "category": "Chairs",
    },
    {
      "image": "https://i.ibb.co/5xg0B5Gh/2.jpg",
      "title": "Modern Chairs",
      "price": "\$45.99",
      "category": "Chairs",
    }, //
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
    {
      "image": "https://i.ibb.co/ymdVmD0b/10.jpg",
      "title": "Leatherette Sofa",
      "price": "\$20.99",
      "category": "Sofas",
    },
  ];

  List<Map<String, dynamic>> getFilteredProducts() {
    String selectedCategory = categories[selectedCategoryIndex]["label"];

    if (selectedCategory == "Popular") {
      return products;
    } else {
      return products
          .where((product) => product["category"] == selectedCategory)
          .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFDF6FF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "FurnitureCo.",
          style: TextStyle(
            color: Color(0xff303030),
            fontWeight: FontWeight.w900,
          ),
        ),
        actions: [
          Icon(Icons.shopping_cart, size: 28, color: Colors.black),
          SizedBox(width: 20),
        ],
      ),

      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Search for furniture",
                hintStyle: TextStyle(color: Colors.grey),
                prefixIcon: Icon(Icons.search, color: Color(0xff303030)),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),

          SizedBox(height: 20),

          // Categories
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(categories.length, (index) {
              final category = categories[index];
              final isSelected = selectedCategoryIndex == index;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedCategoryIndex = index;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: categoryItem(
                    category["icon"],
                    category["label"],
                    isSelected,
                  ),
                ),
              );
            }),
          ),

          SizedBox(height: 20),

          // Product Cards
          Expanded(
            child: SingleChildScrollView(
              child: Wrap(
                spacing: 16,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: getFilteredProducts().map((product) {
                  return productCard(
                    product["image"],
                    product["title"],
                    product["price"],
                  );
                }).toList(),
              ),
            ),
          ),

          SizedBox(height: 20),

          // Bottom Navigation
          // Bottom Navigation
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: tanlangan,
        onTap: (qiymat) {
          setState(() {
            tanlangan = qiymat;
          });

          if (qiymat == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => AsosiyPage()),
            );
          } else if (qiymat == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => MapPage()),
            );
          } else if (qiymat == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => FavoritePage()),
            );
          } else if (qiymat == 3) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => ProfilePage()),
            );
          }
        },
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home, size: 35), label: ""),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined, size: 35),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border_rounded, size: 35),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded, size: 35),
            label: "",
          ),
        ],
      ),
    );
  }

  Widget categoryItem(IconData icon, String label, bool isSelected) {
    return Column(
      children: [
        Container(
          height: 44,
          width: 44,
          decoration: BoxDecoration(
            color: isSelected ? Colors.black : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? Colors.black : Colors.grey.shade300,
            ),
          ),
          child: Icon(
            icon,
            color: isSelected ? Colors.white : Colors.grey,
            size: 24,
          ),
        ),
        SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.black : Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget productCard(String imageUrl, String title, String price) {
    return Container(
      width: 157,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(imageUrl, height: 150, fit: BoxFit.contain),
          SizedBox(height: 8),
          Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
          SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(price, style: TextStyle(color: Colors.black)),

              /// 🔽 Icon tugmasi bosilganda yangi sahifaga o‘tadi:
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(
                        title: title,
                        price: price,
                        imageUrl: imageUrl,
                      ),
                    ),
                  );
                },
                child: Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                  child: Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.black,
                    size: 18,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildImageCard(String imageUrl) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      width: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 4,
            offset: Offset(2, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(imageUrl, fit: BoxFit.cover, height: 160),
      ),
    );
  }

  Widget buildNavIcon(IconData icon, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedBottomIndex = index;
        });
      },
      child: Icon(
        icon,
        color: selectedBottomIndex == index ? Colors.black : Colors.grey,
        size: 30,
      ),
    );
  }
}

// 🗺 Map Page
class MapPage extends StatefulWidget {
  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  int tanlangan = 1;

  @override
  Widget build(BuildContext context) {
    final bookmarked = BookmarkedProducts().products;
    return Scaffold(
      appBar: AppBar(title: Text("Bookmarked Products")),
      body: bookmarked.isEmpty
          ? Center(child: Text("No bookmarked products"))
          : ListView.builder(
              itemCount: bookmarked.length,
              itemBuilder: (context, index) {
                final product = bookmarked[index];
                return ListTile(
                  leading: Image.network(
                    product['imageUrl'],
                    width: 60,
                    fit: BoxFit.cover,
                  ),
                  title: Text(product['title']),
                  subtitle: Text(product['price']),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailPage(
                          title: product['title'],
                          price: product['price'],
                          imageUrl: product['imageUrl'],
                        ),
                      ),
                    );
                  },
                );
              },
            ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: tanlangan,
        onTap: (qiymat) {
          setState(() {
            tanlangan = qiymat;
          });

          if (qiymat == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => AsosiyPage()),
            );
          } else if (qiymat == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => MapPage()),
            );
          } else if (qiymat == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => FavoritePage()),
            );
          } else if (qiymat == 3) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => ProfilePage()),
            );
          }
        },
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home, size: 35), label: ""),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined, size: 35),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border_rounded, size: 35),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded, size: 35),
            label: "",
          ),
        ],
      ),
    );
  }
}

// Bu global sevimli mahsulotlar ro'yxati uchun singleton klass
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

  void removeProduct(String title) {
    products.removeWhere((p) => p['title'] == title);
  }
}

// Sizning FavoritePage-ni o'zgartirilgan ko'rinishi:
class FavoritePage extends StatefulWidget {
  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  int tanlangan = 2;

  @override
  Widget build(BuildContext context) {
    final favProducts = FavoriteProducts().products;

    return Scaffold(
      appBar: AppBar(title: Text("Favorite Page")),
      body: favProducts.isEmpty
          ? Center(
              child: Text(
                "No favorite products yet.",
                style: TextStyle(fontSize: 20, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: favProducts.length,
              itemBuilder: (context, index) {
                final product = favProducts[index];
                return ListTile(
                  leading: Image.network(
                    product['imageUrl'],
                    width: 60,
                    fit: BoxFit.cover,
                  ),
                  title: Text(product['title']),
                  subtitle: Text(product['price']),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        FavoriteProducts().removeProduct(product['title']);
                      });
                    },
                  ),
                  onTap: () {
                    // Bu yerda product tafsilot sahifasiga o'tish uchun
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailPage(
                          title: product['title'],
                          price: product['price'],
                          imageUrl: product['imageUrl'],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: tanlangan,
        onTap: (qiymat) {
          setState(() {
            tanlangan = qiymat;
          });

          if (qiymat == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => AsosiyPage()),
            );
          } else if (qiymat == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => MapPage()),
            );
          } else if (qiymat == 2) {
            // hozirgi sahifa
          } else if (qiymat == 3) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => ProfilePage()),
            );
          }
        },
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home, size: 35), label: ""),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined, size: 35),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border_rounded, size: 35),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded, size: 35),
            label: "",
          ),
        ],
      ),
    );
  }
}

// 👤 Profile Page

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String name = "muxammad";
  String email = "muxammad@example.com";
  String phone = "+998 90 123 45 67";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).brightness == Brightness.dark
                  ? Colors.blueGrey.shade900
                  : Colors.white70,
              Theme.of(context).brightness == Brightness.dark
                  ? Colors.black
                  : Colors.purpleAccent.shade100,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                "My Profile",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // Profil rasmi
              CircleAvatar(
                radius: 60,
                backgroundImage: const NetworkImage(
                  "https://i.ibb.co/PGv8ZzG/me.jpg",
                ),
                backgroundColor: Colors.white.withOpacity(0.3),
              ),

              const SizedBox(height: 15),
              Text(
                name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                email,
                style: const TextStyle(fontSize: 16, color: Colors.white),
              ),
              const SizedBox(height: 20),

              // Edit tugmasi
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white.withOpacity(0.8),
                  foregroundColor: Colors.black87,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () async {
                  final updatedData = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditProfilePage(
                        currentName: name,
                        currentEmail: email,
                        currentPhone: phone,
                      ),
                    ),
                  );
                  if (updatedData != null) {
                    setState(() {
                      name = updatedData['name'];
                      email = updatedData['email'];
                      phone = updatedData['phone'];
                    });
                  }
                },
                icon: const Icon(Icons.edit),
                label: const Text("Edit Profile"),
              ),

              const SizedBox(height: 30),

              // Ma'lumotlar kartalari
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _buildInfoCard(Icons.phone, "Phone", phone, context),
                    _buildInfoCard(
                      Icons.location_on,
                      "Address",
                      "Andijon, Uzbekistan",
                      context,
                    ),
                    _buildInfoCard(
                      Icons.info,
                      "About Me",
                      "Flutter developer & UI designer",
                      context,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: tanlangan,
        onTap: (qiymat) {
          setState(() {
            tanlangan = qiymat;
          });

          if (qiymat == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => AsosiyPage()),
            );
          } else if (qiymat == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => MapPage()),
            );
          } else if (qiymat == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => FavoritePage()),
            );
          } else if (qiymat == 3) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => ProfilePage()),
            );
          }
        },
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home, size: 35), label: ""),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined, size: 35),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border_rounded, size: 35),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded, size: 35),
            label: "",
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(
    IconData icon,
    String title,
    String subtitle,
    BuildContext context,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).primaryColor),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}

class EditProfilePage extends StatefulWidget {
  final String currentName;
  final String currentEmail;
  final String currentPhone;

  const EditProfilePage({
    super.key,
    required this.currentName,
    required this.currentEmail,
    required this.currentPhone,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.currentName);
    emailController = TextEditingController(text: widget.currentEmail);
    phoneController = TextEditingController(text: widget.currentPhone);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Profile"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: phoneController,
              decoration: const InputDecoration(labelText: "Phone"),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                Navigator.pop(context, {
                  'name': nameController.text,
                  'email': emailController.text,
                  'phone': phoneController.text,
                });
              },
              child: const Text("Save Changes"),
            ),
          ],
        ),
      ),
    );
  }
}
