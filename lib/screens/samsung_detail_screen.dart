import 'package:flutter/material.dart';
import '../../widgets/app_header.dart';

class SamsungDetailScreen extends StatelessWidget {
  const SamsungDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            _HeroBanner(),
            _DescriptionSection(),
            _RelatedProducts(),
            _OtherBrandsSection(),
            AppFooter(),
          ],
        ),
      ),
    );
  }
}

// ── Hero banner ───────────────────────────────────────────────────────────────

class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 280,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1428A0), Color(0xFF0284c7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Background design
          Positioned(
            right: -40,
            top: -20,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.05),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.smartphone, color: Colors.white, size: 64),
                const SizedBox(height: 12),
                const Text(
                  'Samsung Galaxy S25 Ultra',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'El smartphone insignia más avanzado',
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF1428A0),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text(
                        'Comprar ahora',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text(
                        'Ver especificaciones',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Description section ───────────────────────────────────────────────────────

class _DescriptionSection extends StatelessWidget {
  const _DescriptionSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Descripción',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Text(
            'El Samsung Galaxy S25 Ultra es el smartphone insignia más avanzado de Samsung, diseñado para usuarios que buscan tecnología de vanguardia, rendimiento máximo, cámaras profesionales y una experiencia móvil sin compromisos.',
            style: TextStyle(fontSize: 15, height: 1.6),
          ),
          SizedBox(height: 20),
          _SpecCard(
            icon: Icons.screen_rotation,
            title: '⭐ Pantalla y diseño',
            description:
                'Pantalla Dynamic AMOLED 2X de 6.9" QHD+, frecuencia adaptativa 120Hz, marco de titanio y Gorilla Glass Armor 2.',
          ),
          SizedBox(height: 12),
          _SpecCard(
            icon: Icons.memory,
            title: '💪 Rendimiento poderoso',
            description:
                'Procesador Snapdragon 8 Elite for Galaxy, 12 GB RAM, opciones de almacenamiento hasta 1 TB.',
          ),
          SizedBox(height: 12),
          _SpecCard(
            icon: Icons.camera_alt,
            title: '📷 Cámaras profesionales',
            description:
                'Sistema de cuatro cámaras con sensor principal de alta resolución para fotos y video de calidad cinematográfica.',
          ),
          SizedBox(height: 12),
          _SpecCard(
            icon: Icons.battery_charging_full,
            title: '🔋 Batería larga duración',
            description:
                'Batería de gran capacidad con carga rápida de 45W y carga inalámbrica para un día completo de uso.',
          ),
        ],
      ),
    );
  }
}

class _SpecCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _SpecCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFf0f9ff),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF0284c7).withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 6),
          Text(description,
              style: const TextStyle(fontSize: 14, height: 1.5)),
        ],
      ),
    );
  }
}

// ── Related products ──────────────────────────────────────────────────────────

class _RelatedProducts extends StatelessWidget {
  const _RelatedProducts();

  @override
  Widget build(BuildContext context) {
    final products = [
      _ProductData(
        name: 'Samsung Galaxy Watch 6',
        price: '\$842.833 COP',
        icon: Icons.watch,
        color: const Color(0xFF1428A0),
      ),
      _ProductData(
        name: 'Samsung Galaxy Buds 3',
        price: '\$420.436 COP',
        icon: Icons.headphones,
        color: const Color(0xFF0284c7),
      ),
      _ProductData(
        name: 'Cargador Samsung 45W',
        price: '\$73.670 COP',
        icon: Icons.cable,
        color: const Color(0xFF6b7280),
      ),
    ];

    return Container(
      color: const Color(0xFFf8fafc),
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Productos Relacionados',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: products.map((p) => _ProductCard(product: p)).toList(),
          ),
        ],
      ),
    );
  }
}

class _ProductData {
  final String name;
  final String price;
  final IconData icon;
  final Color color;

  const _ProductData({
    required this.name,
    required this.price,
    required this.icon,
    required this.color,
  });
}

class _ProductCard extends StatefulWidget {
  final _ProductData product;
  const _ProductCard({required this.product});

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<_ProductCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered ? 1.05 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: Container(
          width: 200,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: widget.product.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(widget.product.icon,
                    color: widget.product.color, size: 50),
              ),
              const SizedBox(height: 12),
              Text(
                widget.product.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 6),
              Text(
                widget.product.price,
                style: TextStyle(
                  color: widget.product.color,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Other brands section ──────────────────────────────────────────────────────

class _OtherBrandsSection extends StatelessWidget {
  const _OtherBrandsSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          const Text(
            'Otras Marcas',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 24,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: [
              _BrandButton(
                label: 'Apple',
                icon: Icons.phone_iphone,
                route: '/iphone',
                color: Colors.black,
              ),
              _BrandButton(
                label: 'Xiaomi',
                icon: Icons.phone_android,
                route: '/xiaomi',
                color: const Color(0xFFFF6900),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BrandButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final String route;
  final Color color;

  const _BrandButton({
    required this.label,
    required this.icon,
    required this.route,
    required this.color,
  });

  @override
  State<_BrandButton> createState() => _BrandButtonState();
}

class _BrandButtonState extends State<_BrandButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => Navigator.pushNamed(context, widget.route),
        child: AnimatedScale(
          scale: _hovered ? 1.1 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: Container(
            width: 140,
            height: 90,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(widget.icon, color: widget.color, size: 32),
                const SizedBox(height: 6),
                Text(
                  widget.label,
                  style: TextStyle(
                      color: widget.color, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}