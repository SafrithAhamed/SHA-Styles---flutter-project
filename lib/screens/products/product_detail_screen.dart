import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/product_provider.dart';
import '../../models/product_model.dart';
import '../../widgets/side_drawer.dart';
import '../../routes/app_routes.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _selectedIndex = 1;
  int _selectedThumbnail = 0;
  int _selectedColor = 0;
  int _selectedSize = 1; // 'S' selected by default
  int _quantity = 1;

  final List<Color> _colors = [
    const Color(0xffd4af37), // Champagne gold
    const Color(0xff1b1d0e), // Black
    const Color(0xff333a26), // Dark Olive
  ];

  final List<String> _sizes = ['XS', 'S', 'M', 'L', 'XL'];

  @override
  Widget build(BuildContext context) {
    final String? productId = ModalRoute.of(context)?.settings.arguments as String?;
    final productProvider = Provider.of<ProductProvider>(context);
    final product = productId != null ? productProvider.getProductById(productId) : null;

    if (product == null) {
      return Scaffold(
        backgroundColor: const Color(0xfffbfbe2),
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xff1b1d0e)),
            onPressed: () => Navigator.pop(context),
          ),
          backgroundColor: const Color(0xfffbfbe2),
          elevation: 0,
        ),
        body: const Center(child: Text('Product not found')),
      );
    }
    
    return Scaffold(
      backgroundColor: const Color(0xfffbfbe2),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xff1b1d0e)),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: const Color(0xfffbfbe2),
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xff1b1d0e)),
        title: Text(
          'SHA STYLES',
          style: GoogleFonts.notoSerif(
            color: const Color(0xff735c00),
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xff1b1d0e)),
            onPressed: () {},
          ),
          Consumer<CartProvider>(
            builder: (context, cartProvider, child) {
              return Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_bag_outlined, color: Color(0xff1b1d0e)),
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.cart);
                    },
                  ),
                  if (cartProvider.itemCount > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Color(0xff735c00),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${cartProvider.itemCount}',
                          style: GoogleFonts.plusJakartaSans(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Text(
                product.category.toUpperCase(),
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff735c00),
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              // Hero Image
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      product.image,
                      width: double.infinity,
                      height: 480,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    right: 16,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xffe6e6cf).withValues(alpha: 0.8),
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(8),
                      child: const Icon(
                        Icons.fullscreen,
                        color: Color(0xff735c00),
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Thumbnails
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(4, (index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedThumbnail = index;
                      });
                    },
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: _selectedThumbnail == index
                              ? const Color(0xff735c00)
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: index == 3
                            ? Container(
                                color: const Color(0xffe6e6cf),
                                child: const Center(
                                  child: Icon(
                                    Icons.play_circle_outline,
                                    color: Color(0xff735c00),
                                  ),
                                ),
                              )
                            : Image.asset(
                                product.image,
                                fit: BoxFit.cover,
                                alignment: Alignment.topCenter,
                              ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 32),
              // Product Info
              Text(
                'HERITAGE COLLECTION',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 8,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: const Color(0xff735c00),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                product.name,
                style: GoogleFonts.notoSerif(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff1b1d0e),
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'RS. ',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xff735c00),
                    ),
                  ),
                  Text(
                    product.price.toStringAsFixed(0),
                    style: GoogleFonts.notoSerif(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xff735c00),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Rs. 6000',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xffa19e8a),
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Colors
              Row(
                children: [
                  Text(
                    'SELECT COLOR : ',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xff1b1d0e),
                    ),
                  ),
                  Text(
                    'CHAMPAGNE GOLD',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff4d4635),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: List.generate(_colors.length, (index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedColor = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 12),
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: _colors[index],
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _selectedColor == index
                              ? const Color(0xff735c00)
                              : Colors.transparent,
                          width: 2,
                        ),
                        boxShadow: [
                          if (_selectedColor == index)
                            BoxShadow(
                              color: const Color(0xff735c00).withValues(alpha: 0.2),
                              blurRadius: 4,
                              spreadRadius: 2,
                            ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),
              // Sizes
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'SELECT SIZE',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xff1b1d0e),
                    ),
                  ),
                  Text(
                    'SIZE GUIDE',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xffa68a27),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_sizes.length, (index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedSize = index;
                      });
                    },
                    child: Container(
                      width: 56,
                      height: 40,
                      decoration: BoxDecoration(
                        color: _selectedSize == index
                            ? Colors.white
                            : const Color(0xfffbfbe2),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                          color: _selectedSize == index
                              ? const Color(0xff735c00)
                              : const Color(0xffe6e6cf),
                          width: 1.5,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          _sizes[index],
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            fontWeight: _selectedSize == index
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: _selectedSize == index
                                ? const Color(0xff1b1d0e)
                                : const Color(0xff7f7663),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 32),
              
              // Quantity Stepper (Added)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'QUANTITY',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xff1b1d0e),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xffe6e6cf)),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove, size: 16),
                          onPressed: () {
                            if (_quantity > 1) {
                              setState(() {
                                _quantity--;
                              });
                            }
                          },
                        ),
                        Text(
                          _quantity.toString(),
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xff1b1d0e),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add, size: 16),
                          onPressed: () {
                            setState(() {
                              _quantity++;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Buttons
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Provider.of<CartProvider>(context, listen: false).addItem(
                      product,
                      _sizes[_selectedSize],
                      _colors[_selectedColor],
                      quantity: _quantity,
                    );
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${product.name} added to cart'),
                        duration: const Duration(seconds: 2),
                        backgroundColor: const Color(0xffa68a27),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffa68a27),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'ADD TO CART',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'ADD TO WISHLIST',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xff4d4635),
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Perks
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xffe6e6cf).withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.local_shipping_outlined, size: 16, color: Color(0xff735c00)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'PREMIUM\nDELIVERY',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 8,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xff1b1d0e),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xffe6e6cf).withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.eco_outlined, size: 16, color: Color(0xff735c00)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'ETHICAL\nSOURCING',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 8,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xff1b1d0e),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              // Tabs
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'THE NARRATIVE',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xff735c00),
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        width: 100,
                        height: 2,
                        color: const Color(0xff735c00),
                      ),
                    ],
                  ),
                  const SizedBox(width: 24),
                  Text(
                    'ARTISANSHIP',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xffa19e8a),
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(width: 24),
                  Text(
                    'CLIENTS',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xffa19e8a),
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Description
              Text(
                '"A silhouette that captures the effortless\ngrace of movement."',
                style: GoogleFonts.notoSerif(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff4d4635),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Crafted from the finest hand-loomed mulberry\nsilk, our Heritage Wrap Dress is a masterpiece\nof fluid geometry. Designed to celebrate the\nfemale form without restriction, it features an\nadjustable waist cincher and hand-finished\nhems that dance with every step.',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff4d4635),
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 24),
              // List items
              _buildFeatureItem('01.', '100% pure heavy-weight mulberry silk for\na luxurious, substantial drape.'),
              const SizedBox(height: 16),
              _buildFeatureItem('02.', 'Double-lined bodice for opaqueness and\na structured, clean finish.'),
              const SizedBox(height: 16),
              _buildFeatureItem('03.', 'Artisanal gold-tipped ties for a refined\naesthetic detail.'),
              
              const SizedBox(height: 40),
              // Reviews
              Text(
                'Client Reflections',
                style: GoogleFonts.notoSerif(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff1b1d0e),
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  _buildStars(5, size: 14),
                  const SizedBox(width: 8),
                  Text(
                    '4.9 / 5.0',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xff1b1d0e),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildReviewCard(
                'ELENA V.',
                '"The way the light hits the champagne\ngold silk is simply breathtaking. It feels\nlike wearing liquid gold. The fit is\nversatile and the quality is far beyond\nanything I\'ve seen in mainstream\nluxury."',
              ),
              const SizedBox(height: 16),
              _buildReviewCard(
                'JULIANNE R.',
                '"Perfect for evening galas. I received\nendless compliments on the drape of\nthe skirt. SHA STYLES has truly\nmastered the art of sustainable luxury."',
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  'VIEW ALL 24 REVIEWS',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xffa68a27),
                    letterSpacing: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xfffbfbe2),
          border: Border(
            top: BorderSide(color: Color(0xffe4e4cc), width: 1),
          ),
        ),
        child: BottomNavigationBar(
          backgroundColor: const Color(0xfffbfbe2),
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          selectedItemColor: const Color(0xff735c00),
          unselectedItemColor: const Color(0xff4d4635),
          selectedLabelStyle: GoogleFonts.plusJakartaSans(fontSize: 10, fontWeight: FontWeight.w600),
          unselectedLabelStyle: GoogleFonts.plusJakartaSans(fontSize: 10, fontWeight: FontWeight.w500),
          elevation: 0,
          onTap: (index) {
            if (index == _selectedIndex) return;
            switch (index) {
              case 0:
                Navigator.pushReplacementNamed(context, AppRoutes.home);
                break;
              case 1:
                Navigator.pushReplacementNamed(context, AppRoutes.productListing);
                break;
              case 2:
                Navigator.pushReplacementNamed(context, AppRoutes.cart);
                break;
              case 3:
                Navigator.pushReplacementNamed(context, AppRoutes.profile);
                break;
            }
          },
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'HOME',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_outlined),
              activeIcon: Icon(Icons.grid_view),
              label: 'CATEGORY',
            ),
            BottomNavigationBarItem(
              icon: Consumer<CartProvider>(
                builder: (context, cart, child) {
                  if (cart.itemCount > 0) {
                    return Badge(
                      label: Text(cart.itemCount.toString()),
                      child: const Icon(Icons.shopping_bag_outlined),
                    );
                  }
                  return const Icon(Icons.shopping_bag_outlined);
                },
              ),
              activeIcon: Consumer<CartProvider>(
                builder: (context, cart, child) {
                  if (cart.itemCount > 0) {
                    return Badge(
                      label: Text(cart.itemCount.toString()),
                      child: const Icon(Icons.shopping_bag),
                    );
                  }
                  return const Icon(Icons.shopping_bag);
                },
              ),
              label: 'CART',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'PROFILE',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem(String number, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          number,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: const Color(0xffa68a27),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: const Color(0xff4d4635),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStars(int count, {double size = 10}) {
    return Row(
      children: List.generate(count, (index) {
        return Icon(Icons.star, color: const Color(0xff735c00), size: size);
      }),
    );
  }

  Widget _buildReviewCard(String name, String review) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xfff5f5ea),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xff1b1d0e),
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'VERIFIED COLLECTOR',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 6,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xffa19e8a),
                      letterSpacing: 1.0,
                    ),
                  ),
                ],
              ),
              _buildStars(5),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            review,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              fontStyle: FontStyle.italic,
              color: const Color(0xff4d4635),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
