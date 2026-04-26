import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../widgets/side_drawer.dart';
import '../../routes/app_routes.dart';

class KidsCategoryScreen extends StatefulWidget {
  const KidsCategoryScreen({super.key});

  @override
  State<KidsCategoryScreen> createState() => _KidsCategoryScreenState();
}

class _KidsCategoryScreenState extends State<KidsCategoryScreen> {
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
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  Text(
                    'LITTLE LUMINARIES',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xff735c00),
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'The Kids\nHeritage\nCollection',
                    style: GoogleFonts.notoSerif(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xff1b1d0e),
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Filter Chips
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildChip('All Collections', isSelected: true),
                        const SizedBox(width: 12),
                        _buildChip('Infant Silk', isSelected: false),
                        const SizedBox(width: 12),
                        _buildChip('Little G...', isSelected: false),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Hero Product
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/images/kids images/Screenshot 2026-04-26 102646.png',
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hand-Embroidered\nTunic',
                            style: GoogleFonts.notoSerif(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xff1b1d0e),
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Pure Mulberry Silk & Cotton Blend',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xff7f7663),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 4.0),
                            child: Text(
                              'Rs. ',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 8,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xff735c00),
                              ),
                            ),
                          ),
                          Text(
                            '1250',
                            style: GoogleFonts.notoSerif(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xff735c00),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  // Grid row 1
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildGridItem(
                          'IVORY LACE GOWN',
                          '1820',
                          'Screenshot 2026-04-26 102757.png',
                          hasHeart: true,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildGridItem(
                          'REGENCY WAISTCOAT\nSET',
                          '1500',
                          'Screenshot 2026-04-26 102958.png',
                          alignmentOffset: true,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Grid row 2
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildGridItem(
                          'OATMEAL CASHMERE\nROMPER',
                          '980',
                          'Screenshot 2026-04-26 103033.png',
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(child: Container()),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Gifting Suite (Full width container but with margins)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              decoration: BoxDecoration(
                color: const Color(0xffe9e9d6), // slightly darker than bg
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/images/kids images/Screenshot 2026-04-26 103113.png',
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'The Heirloom\nGifting Suite',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.notoSerif(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xff1b1d0e),
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Curated sets designed to be\npassed down through\ngenerations. Crafted in limited\nquantities.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xff4d4635),
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xffa68a27), // Goldish tone
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Text(
                      'DISCOVER GIFTING',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            // Final Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildGridItem(
                      'FLORA SILK DAY DRESS',
                      '2200',
                      'Screenshot 2026-04-26 103144.png',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildGridItem(
                      'MINI HERITAGE\nSHERWANI',
                      '2850',
                      'Screenshot 2026-04-26 103208.png',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xff735c00) : const Color(0xffe6e6cf),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 10,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          color: isSelected ? const Color(0xfffbfbe2) : const Color(0xff4d4635),
        ),
      ),
    );
  }

  Widget _buildGridItem(String title, String price, String imagePath, {bool hasHeart = false, bool alignmentOffset = false}) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.productDetail,
          arguments: {
            'name': title,
            'price': price,
            'image': 'assets/images/kids images/$imagePath',
          },
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (alignmentOffset) const SizedBox(height: 20),
          Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/images/kids images/$imagePath',
                width: double.infinity,
                height: 160,
                fit: BoxFit.cover,
              ),
            ),
            if (hasHeart)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(4),
                  child: const Icon(
                    Icons.favorite_border,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 8,
            fontWeight: FontWeight.w700,
            color: const Color(0xff1b1d0e),
            height: 1.2,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 2.0),
              child: Text(
                'Rs. ',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 6,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff735c00),
                ),
              ),
            ),
            Text(
              price,
              style: GoogleFonts.notoSerif(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: const Color(0xff735c00),
              ),
            ),
          ],
        ),
      ],
    ),
    );
  }
}
