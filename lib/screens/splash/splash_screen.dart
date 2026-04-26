import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeIn,
      ),
    );

    _animationController.forward();

    // Navigate to login after a delay
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted && !_navigated) {
        _navigated = true;
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _navigateToHome() {
    if (mounted && !_navigated) {
      _navigated = true;
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFBFBE2), // surface
              Color(0xFFE9C349), // primary_fixed_dim
            ],
            stops: [0.3, 1.0],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // App Title
                      Text(
                        'SHA STYLES',
                        style: GoogleFonts.notoSerif(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF735C00), // primary
                          letterSpacing: 4.0,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Line Separator
                      Container(
                        width: 40,
                        height: 1,
                        color: const Color(0xFFD0C5AF), // outline_variant
                      ),
                      const SizedBox(height: 16),
                      // Tagline
                      Text(
                        'Elegance in Every Style',
                        style: GoogleFonts.notoSerif(
                          fontSize: 16,
                          fontStyle: FontStyle.italic,
                          color: const Color(0xFF4D4635), // on_surface_variant
                          letterSpacing: 1.0,
                        ),
                      ),
                      const SizedBox(height: 64),
                      // Loading indicator
                      const SizedBox(
                        width: 40,
                        height: 40,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Color(0xFF735C00), // primary
                          ),
                        ),
                      ),
                      const SizedBox(height: 64),
                      // Button
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 48),
                        child: InkWell(
                          onTap: _navigateToHome,
                          borderRadius: BorderRadius.circular(9999),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(9999),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF735C00), // primary
                                  Color(0xFFD4AF37), // primary_container
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                'ENTER THE ATELIER',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      // Discover link
                      GestureDetector(
                        onTap: _navigateToHome,
                        child: Text(
                          'DISCOVER THE COLLECTION',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF7F7663), // outline
                            letterSpacing: 2.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Footer
                Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: Text(
                    'PREMIUM FASHION SRI LANKA',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 8,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFFD0C5AF), // outline_variant
                      letterSpacing: 4.0,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
