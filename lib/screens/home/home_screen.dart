import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../routes/app_routes.dart';
import '../../widgets/side_drawer.dart';
import '../../providers/product_provider.dart';
import '../../providers/cart_provider.dart';
import '../../models/product_model.dart';
import '../../data/app_data.dart' as data;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBE2),
      extendBodyBehindAppBar: true,
      extendBody: true,
      drawer: const SideDrawer(),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFBFBE2).withValues(alpha: 0.8),
        elevation: 0,
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(color: Colors.transparent),
          ),
        ),
        title: const Text(
          'SHA STYLES',
          style: TextStyle(
            fontFamily: 'Noto Serif',
            fontSize: 20.0,
            fontWeight: FontWeight.w800,
            color: Color(0xFF735C00),
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Color(0xFF735C00)),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF735C00)),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          top: kToolbarHeight + 24.0,
          bottom: 120.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeroSection(context),
            const SizedBox(height: 32.0),
            _buildPromoBanner(context),
            const SizedBox(height: 48.0),
            _buildCollections(context),
            const SizedBox(height: 48.0),
            _buildFeaturedPieces(context),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(context),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    final heroBanner = data.appBanners.isNotEmpty
        ? data.appBanners.first
        : null;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.0),
              color: const Color(0xFFE4E4CC),
            ),
            child: AspectRatio(
              aspectRatio: 4 / 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (heroBanner != null)
                    Image.asset(heroBanner.image, fit: BoxFit.cover),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF1B1D0E).withValues(alpha: 0.6),
                          Colors.transparent,
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.center,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 32.0,
                    left: 32.0,
                    right: 32.0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          heroBanner?.subtitle.toUpperCase() ??
                              'SS24 COLLECTION',
                          style: const TextStyle(
                            fontFamily: 'Plus Jakarta Sans',
                            fontSize: 12.0,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2.0,
                            color: Color(0xFFFFFFFF),
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Text(
                          heroBanner?.title ?? 'New Arrivals',
                          style: const TextStyle(
                            fontFamily: 'Noto Serif',
                            fontSize: 40.0,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFFFFFFFF),
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 24.0),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9999.0),
                            gradient: const LinearGradient(
                              colors: [Color(0xFF735C00), Color(0xFFD4AF37)],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(9999.0),
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.productListing,
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 32.0,
                                  vertical: 14.0,
                                ),
                                child: Text(
                                  heroBanner?.buttonText ??
                                      'Discover the Atelier',
                                  style: const TextStyle(
                                    fontFamily: 'Plus Jakarta Sans',
                                    color: Colors.white,
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 32.0,
                height: 4.0,
                decoration: BoxDecoration(
                  color: const Color(0xFF735C00),
                  borderRadius: BorderRadius.circular(4.0),
                ),
              ),
              const SizedBox(width: 8.0),
              Container(
                width: 8.0,
                height: 4.0,
                decoration: BoxDecoration(
                  color: const Color(0xFFD0C5AF),
                  borderRadius: BorderRadius.circular(4.0),
                ),
              ),
              const SizedBox(width: 8.0),
              Container(
                width: 8.0,
                height: 4.0,
                decoration: BoxDecoration(
                  color: const Color(0xFFD0C5AF),
                  borderRadius: BorderRadius.circular(4.0),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPromoBanner(BuildContext context) {
    final promoBanner = data.appBanners.length > 1 ? data.appBanners[1] : null;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Container(
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5DC),
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  promoBanner?.title ?? '50% OFF',
                  style: const TextStyle(
                    fontFamily: 'Noto Serif',
                    fontSize: 24.0,
                    fontWeight: FontWeight.w800,
                    fontStyle: FontStyle.italic,
                    color: Color(0xFF735C00),
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  promoBanner?.subtitle ?? 'Seasonal Clearance Event',
                  style: const TextStyle(
                    fontFamily: 'Plus Jakarta Sans',
                    fontSize: 14.0,
                    color: Color(0xFF4D4635),
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(8.0),
                border: Border.all(
                  color: const Color(0xFF735C00).withValues(alpha: 0.2),
                ),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(8.0),
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.productListing);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 10.0,
                    ),
                    child: Text(
                      promoBanner?.buttonText.toUpperCase() ?? 'SHOP SALE',
                      style: const TextStyle(
                        fontFamily: 'Plus Jakarta Sans',
                        color: Color(0xFF735C00),
                        fontSize: 12.0,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCollections(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'The Collections',
                    style: TextStyle(
                      fontFamily: 'Noto Serif',
                      fontSize: 24.0,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1B1D0E),
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Container(
                    width: 48.0,
                    height: 4.0,
                    color: const Color(0xFF735C00),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutes.productListing);
                },
                child: Container(
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFF735C00), width: 1.0),
                    ),
                  ),
                  child: const Text(
                    'Explore All',
                    style: TextStyle(
                      fontFamily: 'Plus Jakarta Sans',
                      fontSize: 14.0,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF735C00),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: data.appCategories.take(3).map((cat) {
              IconData icon = Icons.category;
              String route = AppRoutes.productListing;
              if (cat.name == 'Women') {
                icon = Icons.female;
                route = AppRoutes.womenCategory;
              } else if (cat.name == 'Men') {
                icon = Icons.male;
                route = AppRoutes.menCategory;
              } else if (cat.name == 'Kids') {
                icon = Icons.child_care;
                route = AppRoutes.kidsCategory;
              }
              return _buildCategoryItem(
                context,
                icon,
                cat.name.toUpperCase(),
                route,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(
    BuildContext context,
    IconData icon,
    String title,
    String route,
  ) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(context, route);
        },
        child: Column(
          children: [
            Container(
              width: 80.0,
              height: 80.0,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFEAEAD1),
              ),
              child: Icon(icon, color: const Color(0xFF735C00), size: 32.0),
            ),
            const SizedBox(height: 12.0),
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'Plus Jakarta Sans',
                fontSize: 12.0,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
                color: Color(0xFF4D4635),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedPieces(BuildContext context) {
    final featuredProducts = Provider.of<ProductProvider>(
      context,
    ).featuredProducts;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Featured Pieces',
            style: TextStyle(
              fontFamily: 'Noto Serif',
              fontSize: 24.0,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1B1D0E),
            ),
          ),
          const SizedBox(height: 4.0),
          const Text(
            'Handpicked for the modern connoisseur',
            style: TextStyle(
              fontFamily: 'Plus Jakarta Sans',
              fontSize: 14.0,
              color: Color(0xFF4D4635),
            ),
          ),
          const SizedBox(height: 32.0),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 16.0,
            mainAxisSpacing: 32.0,
            childAspectRatio: 0.53,
            children: featuredProducts
                .take(4)
                .map((product) => _buildProductCard(context, product))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Product product) {
    return GestureDetector(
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
          AspectRatio(
            aspectRatio: 3 / 4,
            child: Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.0),
                color: const Color(0xFFEAEAD1),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(product.image, fit: BoxFit.cover),
                  Positioned(
                    top: 12.0,
                    right: 12.0,
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFFBFBE2).withValues(alpha: 0.6),
                      ),
                      child: const Icon(
                        Icons.favorite_border,
                        color: Color(0xFF735C00),
                        size: 20.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16.0),
          Text(
            product.name,
            style: const TextStyle(
              fontFamily: 'Noto Serif',
              fontSize: 16.0,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1B1D0E),
              height: 1.2,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4.0),
          Text(
            product.category,
            style: const TextStyle(
              fontFamily: 'Plus Jakarta Sans',
              fontSize: 12.0,
              color: Color(0xFF4D4635),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8.0),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Rs. ',
                style: TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 10.0,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF735C00),
                ),
              ),
              Text(
                product.price.toStringAsFixed(0),
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 14.0,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF735C00),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBE2).withValues(alpha: 0.9),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32.0)),
        border: Border(
          top: BorderSide(color: const Color(0xFFD0C5AF).withValues(alpha: 0.15)),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF735C00).withValues(alpha: 0.06),
            blurRadius: 40.0,
            offset: const Offset(0, -10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32.0)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 16.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(
                    context,
                    Icons.home,
                    'HOME',
                    AppRoutes.home,
                    isActive: true,
                  ),
                  _buildNavItem(
                    context,
                    Icons.grid_view,
                    'CATEGORY',
                    AppRoutes.productListing,
                  ),
                  _buildNavItem(
                    context,
                    Icons.shopping_bag_outlined,
                    'CART',
                    AppRoutes.cart,
                    badgeCount: Provider.of<CartProvider>(context).itemCount,
                  ),
                  _buildNavItem(
                    context,
                    Icons.person_outline,
                    'PROFILE',
                    AppRoutes.profile,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    IconData icon,
    String label,
    String route, {
    bool isActive = false,
    int badgeCount = 0,
  }) {
    final color = isActive
        ? const Color(0xFF735C00)
        : const Color(0xFF1B1D0E).withValues(alpha: 0.4);

    Widget iconWidget = Icon(icon, color: color, size: 24.0);
    if (badgeCount > 0) {
      iconWidget = Badge(label: Text(badgeCount.toString()), child: iconWidget);
    }

    return GestureDetector(
      onTap: () {
        if (!isActive) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          iconWidget,
          const SizedBox(height: 4.0),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Plus Jakarta Sans',
              fontSize: 10.0,
              fontWeight: isActive ? FontWeight.w800 : FontWeight.w600,
              letterSpacing: 1.0,
              color: color,
            ),
          ),
          if (isActive) ...[
            const SizedBox(height: 4.0),
            Container(
              width: 4.0,
              height: 4.0,
              decoration: const BoxDecoration(
                color: Color(0xFF735C00),
                shape: BoxShape.circle,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
