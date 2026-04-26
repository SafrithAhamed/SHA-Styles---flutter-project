import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../widgets/side_drawer.dart';
import '../../routes/app_routes.dart';

class MenCategoryScreen extends StatefulWidget {
  const MenCategoryScreen({super.key});

  @override
  State<MenCategoryScreen> createState() => _MenCategoryScreenState();
}

class _MenCategoryScreenState extends State<MenCategoryScreen> {
  final List<Map<String, dynamic>> products = [
    {
      "name": "Grand Atelier\nCharcoal Blazer",
      "price": "8500",
      "image": "assets/images/men images/Screenshot 2026-04-26 095655.png",
      "collection": "HERITAGE COLLECTION",
      "description": "Italian wool with 24k gold\nhardware accents.",
    },
    {
      "name": "Architect Poplin Shirt",
      "price": "1800",
      "image": "assets/images/men images/Screenshot 2026-04-26 095752.png",
      "colors": [const Color(0xffffffff), const Color(0xff1b1d0e)],
    },
    {
      "name": "Empire Wool Trousers",
      "price": "2400",
      "image": "assets/images/men images/Screenshot 2026-04-26 095954.png",
    },
    {
      "name": "Silk Road Resort\nShirt",
      "price": "3250",
      "image": "assets/images/men images/Screenshot 2026-04-26 100100.png",
      "description": "Pure Mulberry silk in Golden\nSand.",
    },
  ];

  int _selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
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
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'SHA STYLES',
              style: GoogleFonts.notoSerif(
                color: const Color(0xff735c00),
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xff1b1d0e)),
            onPressed: () {},
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2.0),
          child: Container(
            color: Colors.blue,
            height: 2.0,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Hero Banner
              Container(
                width: double.infinity,
                height: 480,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/men images/Screenshot 2026-04-26 095453.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withValues(alpha: 0.0),
                        Colors.black.withValues(alpha: 0.8),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'The Modern\nMan\nCollection',
                        style: GoogleFonts.notoSerif(
                          fontSize: 32,
                          height: 1.1,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'A curated collection of\nstructured silhouettes, raw\ntextures, and the signature SHA\ngold detailing.',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          height: 1.4,
                          fontWeight: FontWeight.w400,
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // Filter Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildChip('All\nCollections', isSelected: false),
                    const SizedBox(width: 12),
                    _buildChip('Tailored\nShirts', isSelected: true),
                    const SizedBox(width: 12),
                    _buildChip('Formal\nTrousers', isSelected: false),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Product List
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return _buildProductCard(products[index]);
                },
              ),
              const SizedBox(height: 16),
              // Quote Section
              Center(
                child: Column(
                  children: [
                    const Icon(
                      Icons.format_quote,
                      color: Color(0xffd4af37),
                      size: 40,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '"Masculinity is not\nabout the strength of\nthe fabric, but the\nintentionality of the\ncut."',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.notoSerif(
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                        color: const Color(0xff4d4635),
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      '— SHA DESIGN ETHOS',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                        color: const Color(0xff735c00),
                      ),
                    ),
                  ],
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
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'HOME',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_outlined),
              activeIcon: Icon(Icons.grid_view),
              label: 'CATEGORY',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined),
              activeIcon: Icon(Icons.shopping_bag),
              label: 'CART',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'PROFILE',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(String label, {required bool isSelected}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xffd4af37) : const Color(0xffe4e4cc),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Center(
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? const Color(0xff1b1d0e) : const Color(0xff4d4635),
            height: 1.2,
          ),
        ),
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 40.0),
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(
            context,
            AppRoutes.productDetail,
            arguments: product,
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
                  product['image']!,
                  width: double.infinity,
                  height: 380,
                  fit: BoxFit.cover,
                ),
              ),
              if (product['name'] == "Grand Atelier\nCharcoal Blazer")
                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.favorite_border, color: Colors.white),
                      onPressed: () {},
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (product['collection'] != null) ...[
                      Text(
                        product['collection']!,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 8,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                          color: const Color(0xffd4af37),
                        ),
                      ),
                      const SizedBox(height: 4),
                    ],
                    Text(
                      product['name']!,
                      style: GoogleFonts.notoSerif(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xff1b1d0e),
                        height: 1.2,
                      ),
                    ),
                    if (product['description'] != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        product['description']!,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xff7f7663),
                          height: 1.4,
                        ),
                      ),
                    ],
                    if (product['colors'] != null) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: (product['colors'] as List<Color>).map((color) {
                          return Container(
                            margin: const EdgeInsets.only(right: 8),
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                              border: Border.all(color: const Color(0xffd0c5af), width: 1),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rs. ',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xff735c00),
                        ),
                      ),
                      Text(
                        product['price']!,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xff735c00),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      ),
    );
  }
}
