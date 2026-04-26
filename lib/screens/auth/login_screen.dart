import 'package:flutter/material.dart';
import '../../routes/app_routes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFBFBE2), Color(0xFFEFEFD7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
              child: Container(
                padding: const EdgeInsets.all(32.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(32.0),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF735C00).withOpacity(0.06),
                      blurRadius: 40.0,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'SHA STYLES',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Noto Serif',
                        fontSize: 22.0,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF735C00),
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    const Text(
                      'Welcome Back',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Noto Serif',
                        fontSize: 32.0,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1B1D0E),
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 16.0),
                    const Text(
                      'Please enter your credentials to\naccess the collection.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Plus Jakarta Sans',
                        fontSize: 15.0,
                        color: Color(0xFF4D4635),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 40.0),
                    _buildLabelRow('EMAIL ADDRESS'),
                    const SizedBox(height: 8.0),
                    _buildTextField(
                      hintText: 'safrith@shastyles.com',
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 24.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildLabelRow('PASSWORD', includePadding: false),
                        const Text(
                          'FORGOT PASSWORD?',
                          style: TextStyle(
                            fontFamily: 'Plus Jakarta Sans',
                            fontSize: 11.0,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF735C00),
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8.0),
                    _buildTextField(
                      hintText: '••••••••',
                      obscureText: true,
                    ),
                    const SizedBox(height: 40.0),
                    _buildPrimaryButton('LOG IN', context),
                    const SizedBox(height: 40.0),
                    _buildDivider(),
                    const SizedBox(height: 32.0),
                    Row(
                      children: [
                        Expanded(child: _buildSecondaryButton('GOOGLE')),
                        const SizedBox(width: 16.0),
                        Expanded(child: _buildSecondaryButton('FACEBOOK')),
                      ],
                    ),
                    const SizedBox(height: 40.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Don\'t have an account? ',
                          style: TextStyle(
                            fontFamily: 'Plus Jakarta Sans',
                            fontSize: 14.0,
                            color: Color(0xFF4D4635),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacementNamed(context, AppRoutes.register);
                          },
                          child: const Text(
                            'Create Account',
                            style: TextStyle(
                              fontFamily: 'Plus Jakarta Sans',
                              fontSize: 14.0,
                              color: Color(0xFF735C00),
                              fontWeight: FontWeight.w700,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabelRow(String label, {bool includePadding = true}) {
    return Text(
      label,
      style: const TextStyle(
        fontFamily: 'Plus Jakarta Sans',
        fontSize: 11.0,
        fontWeight: FontWeight.w800,
        color: Color(0xFF736334),
        letterSpacing: 1.5,
      ),
    );
  }

  Widget _buildTextField({
    required String hintText,
    bool obscureText = false,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5DC),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: TextField(
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: const TextStyle(
          fontFamily: 'Plus Jakarta Sans',
          color: Color(0xFF1B1D0E),
          fontSize: 15.0,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            color: Color(0xFFAFA794),
            fontSize: 15.0,
            letterSpacing: 1.0,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 18.0),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildPrimaryButton(String text, BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9999.0),
        gradient: const LinearGradient(
          colors: [Color(0xFF735C00), Color(0xFFD4AF37)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF735C00).withOpacity(0.25),
            blurRadius: 20.0,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(9999.0),
          onTap: () {
            Navigator.pushReplacementNamed(context, AppRoutes.home);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            child: Center(
              child: Text(
                text,
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  color: Colors.white,
                  fontSize: 14.0,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(
          child: Divider(
            color: Color(0xFFE4E4CC),
            thickness: 1.0,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'OR CONTINUE WITH',
            style: const TextStyle(
              fontFamily: 'Plus Jakarta Sans',
              fontSize: 10.0,
              fontWeight: FontWeight.w800,
              color: Color(0xFFAFA794),
              letterSpacing: 1.0,
            ),
          ),
        ),
        const Expanded(
          child: Divider(
            color: Color(0xFFE4E4CC),
            thickness: 1.0,
          ),
        ),
      ],
    );
  }

  Widget _buildSecondaryButton(String text) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5DC),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16.0),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 18.0),
            child: Center(
              child: Text(
                text,
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  color: Color(0xFF1B1D0E),
                  fontSize: 13.0,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.0,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
