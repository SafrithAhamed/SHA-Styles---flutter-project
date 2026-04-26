import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../routes/app_routes.dart';

class SideDrawer extends StatelessWidget {
  const SideDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xfffbfbe2),
      child: Column(
        children: [
          // Drawer Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 60, bottom: 30, left: 24, right: 24),
            decoration: const BoxDecoration(
              color: Color(0xfff5f5ea),
              border: Border(
                bottom: BorderSide(
                  color: Color(0xffe6e6cf),
                  width: 1,
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SHA STYLES',
                  style: GoogleFonts.notoSerif(
                    color: const Color(0xff735c00),
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Explore the digital atelier.',
                  style: GoogleFonts.plusJakartaSans(
                    color: const Color(0xff7f7663),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          
          // Drawer Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: [
                _buildDrawerItem(
                  context: context,
                  icon: Icons.home_outlined,
                  title: 'Home',
                  route: AppRoutes.home,
                  isReplacement: true,
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.woman_2_outlined,
                  title: 'Women\'s Collection',
                  route: AppRoutes.womenCategory,
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.man_outlined,
                  title: 'Men\'s Collection',
                  route: AppRoutes.menCategory,
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.child_care_outlined,
                  title: 'Little Luminaries',
                  route: AppRoutes.kidsCategory,
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.grid_view_outlined,
                  title: 'All Products',
                  route: AppRoutes.productListing,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Divider(color: Color(0xffe6e6cf), height: 1),
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.shopping_bag_outlined,
                  title: 'The Cart',
                  route: AppRoutes.cart,
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.credit_card_outlined,
                  title: 'Checkout',
                  route: AppRoutes.checkout,
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.person_outline,
                  title: 'Profile',
                  route: AppRoutes.profile,
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Divider(color: Color(0xffe6e6cf), height: 1),
                ),
                _buildDrawerItem(
                  context: context,
                  icon: Icons.login_outlined,
                  title: 'Login',
                  route: AppRoutes.login,
                ),
              ],
            ),
          ),
          
          // Footer
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '© 2026 SHA STYLES.',
                  style: GoogleFonts.plusJakartaSans(
                    color: const Color(0xffa19e8a),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.0,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String route,
    bool isReplacement = false,
  }) {
    // Check if current route is the active one (rudimentary check)
    final bool isActive = ModalRoute.of(context)?.settings.name == route;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 32, vertical: 4),
      leading: Icon(
        icon,
        color: isActive ? const Color(0xff735c00) : const Color(0xff4d4635),
        size: 22,
      ),
      title: Text(
        title,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 14,
          fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
          color: isActive ? const Color(0xff735c00) : const Color(0xff1b1d0e),
        ),
      ),
      onTap: () {
        // Close drawer first
        Navigator.pop(context);
        
        if (isActive) return;

        if (isReplacement) {
          Navigator.pushReplacementNamed(context, route);
        } else {
          Navigator.pushNamed(context, route);
        }
      },
    );
  }
}
