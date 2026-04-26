import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../widgets/side_drawer.dart';
import '../../routes/app_routes.dart';
import '../../providers/product_provider.dart';
import '../../providers/cart_provider.dart';
import '../../models/product_model.dart';

class WomenCategoryScreen extends StatefulWidget {
  const WomenCategoryScreen({Key? key}) : super(key: key);

  @override
  State<WomenCategoryScreen> createState() => _WomenCategoryScreenState();
}

class _WomenCategoryScreenState extends State<WomenCategoryScreen> {
  int _selectedIndex = 1; // Category selected by default in bottom nav

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final products = productProvider.getProductsByCategory('Women');
    final cartItemCount = context.watch<CartProvider>().itemCount;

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
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                'SPRING/SUMMER 24',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2.0,
                  color: const Color(0xff4d4635),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'The Women\nCollection',
                style: GoogleFonts.notoSerif(
                  fontSize: 36,
                  height: 1.1,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff1b1d0e),
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 24),
              // Horizontal Tabs
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildTab('All Pieces', isSelected: true),
                    const SizedBox(width: 24),
                    _buildTab('Knit Dresses'),
                    const SizedBox(width: 24),
                    _buildTab('Tailored Separates'),
                    const SizedBox(width: 24),
                    _buildTab('Accessories'),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Filter and Sort Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.tune, size: 18, color: Color(0xff4d4635)),
                      const SizedBox(width: 6),
                      Text(
                        'FILTER',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xff4d4635),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        'SORT: FEATURED',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xff4d4635),
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.keyboard_arrow_down, size: 18, color: Color(0xff4d4635)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Product List
              products.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Text(
                          'No products found in this category.',
                          style: GoogleFonts.plusJakartaSans(color: const Color(0xff7f7663)),
                        ),
                      ),
                    )
                  : ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        return _buildProductCard(products[index]);
                      },
                    ),
              const SizedBox(height: 32),
              // Load More Button
              if (products.isNotEmpty)
                Center(
                  child: Container(
                    height: 48,
                    width: 180,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: const LinearGradient(
                        colors: [Color(0xff735c00), Color(0xffd4af37)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'LOAD MORE',
                        style: GoogleFonts.plusJakartaSans(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              if (products.isNotEmpty)
                Center(
                  child: Text(
                    'DISPLAYING ${products.length} OF 84 ITEMS',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xff7f7663),
                      letterSpacing: 1.0,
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
              icon: Badge(
                isLabelVisible: cartItemCount > 0,
                label: Text(cartItemCount.toString()),
                child: const Icon(Icons.shopping_bag_outlined),
              ),
              activeIcon: Badge(
                isLabelVisible: cartItemCount > 0,
                label: Text(cartItemCount.toString()),
                child: const Icon(Icons.shopping_bag),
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

  Widget _buildTab(String title, {bool isSelected = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? const Color(0xff1b1d0e) : const Color(0xff7f7663),
          ),
        ),
        if (isSelected)
          Container(
            margin: const EdgeInsets.only(top: 4),
            height: 2,
            width: 24,
            color: const Color(0xff735c00),
          ),
      ],
    );
  }

  Widget _buildProductCard(Product product) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32.0),
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(
            context,
            AppRoutes.productDetail,
            arguments: product.id,
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                top: 16,
                right: 16,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white70,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.favorite_border, color: Color(0xff4d4635)),
                    onPressed: () {},
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            product.name,
            style: GoogleFonts.notoSerif(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: const Color(0xff1b1d0e),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                'Rs. ',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff735c00),
                ),
              ),
              Text(
                product.price.toStringAsFixed(0),
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff735c00),
                ),
              ),
            ],
          ),
        ],
      ),
      ),
    );
  }
}

