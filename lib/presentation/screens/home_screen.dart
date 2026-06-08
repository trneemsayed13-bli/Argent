import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';  // ✅ إضافة استيراد
import '../../providers/product_provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/favorite_provider.dart';
import '../../providers/user_provider.dart';
import '../../data/models/silver_item.dart';
import '../../data/models/favorite_entity.dart';
import 'product_detail_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  final String? savedEmail;
  final String? savedPassword;

  const HomeScreen({
    super.key,
    this.savedEmail,
    this.savedPassword,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Map<int, bool> _favoriteStatus = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadSavedUser();
      _loadSampleData();
      _loadFavoriteStatus();
    });
  }

  Future<void> _loadSavedUser() async {
    if (widget.savedEmail != null && widget.savedPassword != null) {
      final userProvider = context.read<UserProvider>();
      if (!userProvider.isLoggedIn) {
        await userProvider.login(widget.savedEmail!, widget.savedPassword!);
      }
    }
  }

  Future<void> _loadFavoriteStatus() async {
    final favProvider = context.read<FavoriteProvider>();
    await favProvider.loadFavorites();

    final products = context.read<ProductProvider>().products;
    for (var product in products) {
      if (product.id != null) {
        final isFav = await favProvider.isFavorite(product.id!);
        setState(() {
          _favoriteStatus[product.id!] = isFav;
        });
      }
    }
  }

  // ✅ دالة محسّنة لمنع تكرار المنتجات
  Future<void> _loadSampleData() async {
    final productProvider = context.read<ProductProvider>();
    final prefs = await SharedPreferences.getInstance();
    final hasSampleData = prefs.getBool('has_sample_data') ?? false;

    // ✅ تحميل المنتجات من قاعدة البيانات أولاً
    await productProvider.loadProducts();

    // ✅ إذا لم تكن البيانات التجريبية مضافة من قبل، أضفها مرة واحدة فقط
    if (!hasSampleData) {
      await _addSampleProducts();
      await prefs.setBool('has_sample_data', true);
      // إعادة تحميل المنتجات بعد الإضافة
      await productProvider.loadProducts();
    }

    _loadFavoriteStatus();
  }

  Future<void> _addSampleProducts() async {
    final productProvider = context.read<ProductProvider>();

    final sampleProducts = [
      // ===== Rings (5 منتجات) =====
      SilverItem(
        name: 'Classic Silver Ring',
        description: 'Beautiful handcrafted silver ring with intricate designs',
        price: 150.0,
        imageUrl: 'assets/images/rings_21.jpg',
        category: 'Rings',
      ),
      SilverItem(
        name: 'Elegant Silver Ring',
        description: 'Stunning silver ring perfect for daily wear',
        price: 175.0,
        imageUrl: 'assets/images/rings_22.jpg',
        category: 'Rings',
      ),
      SilverItem(
        name: 'Modern Silver Ring',
        description: 'Contemporary design silver ring',
        price: 200.0,
        imageUrl: 'assets/images/rings_23.jpg',
        category: 'Rings',
      ),
      SilverItem(
        name: 'Vintage Silver Ring',
        description: 'Vintage style silver ring with detailed craftsmanship',
        price: 225.0,
        imageUrl: 'assets/images/rings_24.jpg',
        category: 'Rings',
      ),
      SilverItem(
        name: 'Premium Silver Ring',
        description: 'High-quality silver ring with gemstone accent',
        price: 250.0,
        imageUrl: 'assets/images/rings_25.jpg',
        category: 'Rings',
      ),

      // ===== Bracelets (5 منتجات) =====
      SilverItem(
        name: 'Silver Bracelet Classic',
        description: 'Elegant silver bracelet perfect for any occasion',
        price: 220.0,
        imageUrl: 'assets/images/bracelets_6.jpg',
        category: 'Bracelets',
      ),
      SilverItem(
        name: 'Silver Chain Bracelet',
        description: 'Delicate chain bracelet in sterling silver',
        price: 240.0,
        imageUrl: 'assets/images/bracelets_7.jpg',
        category: 'Bracelets',
      ),
      SilverItem(
        name: 'Silver Bangle',
        description: 'Classic silver bangle with smooth finish',
        price: 260.0,
        imageUrl: 'assets/images/bracelets_8.jpg',
        category: 'Bracelets',
      ),
      SilverItem(
        name: 'Silver Charm Bracelet',
        description: 'Charming silver bracelet with decorative elements',
        price: 280.0,
        imageUrl: 'assets/images/bracelets_9.jpg',
        category: 'Bracelets',
      ),
      SilverItem(
        name: 'Silver Cuff Bracelet',
        description: 'Bold silver cuff bracelet for statement style',
        price: 300.0,
        imageUrl: 'assets/images/bracelets_10.jpg',
        category: 'Bracelets',
      ),

      // ===== Earrings (5 منتجات) =====
      SilverItem(
        name: 'Silver Drop Earrings',
        description: 'Stunning silver drop earrings with gemstone accents',
        price: 180.0,
        imageUrl: 'assets/images/earrings_11.jpg',
        category: 'Earrings',
      ),
      SilverItem(
        name: 'Silver Hoop Earrings',
        description: 'Classic silver hoop earrings for everyday elegance',
        price: 200.0,
        imageUrl: 'assets/images/earrings_12.jpg',
        category: 'Earrings',
      ),
      SilverItem(
        name: 'Silver Stud Earrings',
        description: 'Simple yet elegant silver stud earrings',
        price: 220.0,
        imageUrl: 'assets/images/earrings_13.jpg',
        category: 'Earrings',
      ),
      SilverItem(
        name: 'Silver Dangle Earrings',
        description: 'Graceful silver dangle earrings with movement',
        price: 240.0,
        imageUrl: 'assets/images/earrings_14.jpg',
        category: 'Earrings',
      ),
      SilverItem(
        name: 'Silver Chandelier Earrings',
        description: 'Ornate silver chandelier earrings for special events',
        price: 260.0,
        imageUrl: 'assets/images/earrings_15.jpg',
        category: 'Earrings',
      ),

      // ===== Necklaces (5 منتجات) =====
      SilverItem(
        name: 'Silver Pendant Necklace',
        description: 'Classic silver necklace with beautiful pendant',
        price: 280.0,
        imageUrl: 'assets/images/necklaces_16.jpg',
        category: 'Necklaces',
      ),
      SilverItem(
        name: 'Silver Chain Necklace',
        description: 'Elegant silver chain necklace for layering',
        price: 300.0,
        imageUrl: 'assets/images/necklaces_17.jpg',
        category: 'Necklaces',
      ),
      SilverItem(
        name: 'Silver Choker Necklace',
        description: 'Modern silver choker necklace',
        price: 320.0,
        imageUrl: 'assets/images/necklaces_18.jpg',
        category: 'Necklaces',
      ),
      SilverItem(
        name: 'Silver Lariat Necklace',
        description: 'Stylish silver lariat necklace with Y-drop',
        price: 340.0,
        imageUrl: 'assets/images/necklaces_19.jpg',
        category: 'Necklaces',
      ),
      SilverItem(
        name: 'Silver Statement Necklace',
        description: 'Bold silver statement necklace for special occasions',
        price: 360.0,
        imageUrl: 'assets/images/necklaces_20.jpg',
        category: 'Necklaces',
      ),

      // ===== Anklets (5 منتجات) =====
      SilverItem(
        name: 'Silver Anklet Classic',
        description: 'Delicate silver anklet for summer style',
        price: 120.0,
        imageUrl: 'assets/images/anklets_1.jpg',
        category: 'Anklets',
      ),
      SilverItem(
        name: 'Silver Charm Anklet',
        description: 'Charming silver anklet with small decorative charms',
        price: 140.0,
        imageUrl: 'assets/images/anklets_2.jpg',
        category: 'Anklets',
      ),
      SilverItem(
        name: 'Silver Chain Anklet',
        description: 'Simple silver chain anklet with adjustable length',
        price: 160.0,
        imageUrl: 'assets/images/anklets_3.jpg',
        category: 'Anklets',
      ),
      SilverItem(
        name: 'Silver Beaded Anklet',
        description: 'Silver anklet with beautiful silver beads',
        price: 180.0,
        imageUrl: 'assets/images/anklets_4.jpg',
        category: 'Anklets',
      ),
      SilverItem(
        name: 'Silver Layered Anklet',
        description: 'Multi-layered silver anklet for trendy look',
        price: 200.0,
        imageUrl: 'assets/images/anklets_5.jpg',
        category: 'Anklets',
      ),

      // ===== Sets (5 منتجات) =====
      SilverItem(
        name: 'Silver Jewelry Set Classic',
        description: 'Complete silver jewelry set for special events',
        price: 450.0,
        imageUrl: 'assets/images/sets_26.jpg',
        category: 'Sets',
      ),
      SilverItem(
        name: 'Silver Bridal Set',
        description: 'Elegant silver bridal set with necklace and earrings',
        price: 500.0,
        imageUrl: 'assets/images/sets_27.jpg',
        category: 'Sets',
      ),
      SilverItem(
        name: 'Silver Party Set',
        description: 'Glamorous silver set perfect for parties',
        price: 550.0,
        imageUrl: 'assets/images/sets_28.jpg',
        category: 'Sets',
      ),
      SilverItem(
        name: 'Silver Everyday Set',
        description: 'Versatile silver set for daily wear',
        price: 600.0,
        imageUrl: 'assets/images/sets_29.jpg',
        category: 'Sets',
      ),
      SilverItem(
        name: 'Silver Luxury Set',
        description: 'Premium silver jewelry set with exquisite details',
        price: 650.0,
        imageUrl: 'assets/images/sets_30.jpg',
        category: 'Sets',
      ),
    ];

    for (var product in sampleProducts) {
      await productProvider.addProduct(product);
    }
  }

  Future<void> _toggleFavorite(SilverItem product) async {
    if (product.id == null) return;

    final favProvider = context.read<FavoriteProvider>();
    final currentStatus = _favoriteStatus[product.id!] ?? false;

    final favorite = FavoriteEntity(
      productId: product.id!,
      productName: product.name,
      productImage: product.imageUrl,
      productPrice: product.price,
      addedDate: DateTime.now().toString(),
    );

    await favProvider.toggleFavorite(favorite);

    setState(() {
      _favoriteStatus[product.id!] = !currentStatus;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          !currentStatus ? 'Added to favorites ❤️' : 'Removed from favorites',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Argent'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Consumer<CartProvider>(
              builder: (context, cartProvider, child) {
                return Stack(
                  children: [
                    const Icon(Icons.shopping_cart),
                    if (cartProvider.itemCount > 0)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${cartProvider.itemCount}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FavoritesScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
              ),
              onChanged: (value) {
                context.read<ProductProvider>().searchProducts(value);
              },
            ),
          ),
          Expanded(
            child: Consumer<ProductProvider>(
              builder: (context, productProvider, child) {
                if (productProvider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (productProvider.products.isEmpty) {
                  return const Center(child: Text('No products found'));
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: productProvider.products.length,
                  itemBuilder: (context, index) {
                    final product = productProvider.products[index];
                    return _buildProductCard(context, product);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, SilverItem product) {
    final isFavorite = _favoriteStatus[product.id] ?? false;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailScreen(product: product),
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.purple.shade100,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                    ),
                    child: product.imageUrl.isNotEmpty
                        ? Image.asset(
                      product.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.shopping_bag,
                          size: 64,
                          color: Colors.purple.shade300,
                        );
                      },
                    )
                        : Icon(
                      Icons.shopping_bag,
                      size: 64,
                      color: Colors.purple.shade300,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.category,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '₺${product.price.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: Colors.purple,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.add_shopping_cart, color: Colors.purple),
                            onPressed: () {
                              context.read<CartProvider>().addToCart(product);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('${product.name} added to cart')),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : Colors.grey,
                ),
                onPressed: () => _toggleFavorite(product),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}