import 'package:flutter/material.dart';
import '../widgets/app_header.dart';

class BrandScreen extends StatelessWidget {
  final String brand;
  const BrandScreen({super.key, required this.brand});

  @override
  Widget build(BuildContext context) {
    final config = _brandConfig(brand);
    return Scaffold(
      appBar: const AppHeader(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 260,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: config.gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(config.icon, color: Colors.white, size: 72),
                  const SizedBox(height: 12),
                  Text(
                    brand,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    config.tagline,
                    style: const TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Próximamente más productos...',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 40),
            const AppFooter(),
          ],
        ),
      ),
    );
  }

  _BrandConfig _brandConfig(String brand) {
    switch (brand) {
      case 'IPHONE':
        return _BrandConfig(
          gradientColors: const [Colors.black, Color(0xFF374151)],
          icon: Icons.phone_iphone,
          tagline: 'Think different.',
        );
      case 'XIAOMI':
        return _BrandConfig(
          gradientColors: const [Color(0xFFFF6900), Color(0xFFf97316)],
          icon: Icons.phone_android,
          tagline: 'Innovation for everyone.',
        );
      default:
        return _BrandConfig(
          gradientColors: const [Color(0xFF0284c7), Color(0xFF0ea5e9)],
          icon: Icons.smartphone,
          tagline: 'Descubre más.',
        );
    }
  }
}

class _BrandConfig {
  final List<Color> gradientColors;
  final IconData icon;
  final String tagline;

  const _BrandConfig({
    required this.gradientColors,
    required this.icon,
    required this.tagline,
  });
}