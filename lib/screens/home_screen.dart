import 'package:flutter/material.dart';
import '../../widgets/app_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── SLIDER ──────────────────────────────────────────
            _SliderBanner(),

            // ── MARCAS ──────────────────────────────────────────
            const _BrandsSection(),

            // ── NOSOTROS ────────────────────────────────────────
            const _AboutSection(),

            // ── CTA ─────────────────────────────────────────────
            const _CtaSection(),

            // ── FOOTER ──────────────────────────────────────────
            const AppFooter(),
          ],
        ),
      ),
    );
  }
}

// ── Slider banner ────────────────────────────────────────────────────────────

class _SliderBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 220,
      color: const Color(0xFF0284c7),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Placeholder gradient en lugar de imagen
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0284c7), Color(0xFF0ea5e9)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  '📱 TodoCelular',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Los mejores smartphones al mejor precio',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Brands section ───────────────────────────────────────────────────────────

class _BrandsSection extends StatelessWidget {
  const _BrandsSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        children: [
          const Text(
            'CONOCE NUESTRAS MARCAS',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 32),
          Wrap(
            alignment: WrapAlignment.spaceEvenly,
            spacing: 24,
            runSpacing: 24,
            children: [
              _BrandLogo(
                label: 'Apple',
                route: '/iphone',
                icon: Icons.phone_iphone,
                color: Colors.black,
              ),
              _BrandLogo(
                label: 'Samsung',
                route: '/samsung',
                icon: Icons.smartphone,
                color: const Color(0xFF1428A0),
              ),
              _BrandLogo(
                label: 'Xiaomi',
                route: '/xiaomi',
                icon: Icons.phone_android,
                color: const Color(0xFFFF6900),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BrandLogo extends StatefulWidget {
  final String label;
  final String route;
  final IconData icon;
  final Color color;

  const _BrandLogo({
    required this.label,
    required this.route,
    required this.icon,
    required this.color,
  });

  @override
  State<_BrandLogo> createState() => _BrandLogoState();
}

class _BrandLogoState extends State<_BrandLogo> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => Navigator.pushNamed(context, widget.route),
        child: AnimatedScale(
          scale: _hovered ? 1.15 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: Container(
            width: 120,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(widget.icon, color: widget.color, size: 30),
                const SizedBox(height: 4),
                Text(
                  widget.label,
                  style: TextStyle(
                    color: widget.color,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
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

// ── About / Nosotros section ─────────────────────────────────────────────────

class _AboutSection extends StatelessWidget {
  const _AboutSection();

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 32, bottom: 16),
          child: Text(
            '¿POR QUÉ COMPRAR CON NOSOTROS?',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ),
        // Row 1 – image left, text right
        isMobile
            ? _AboutRow1Vertical()
            : const _AboutRow1(),
        // Row 2 – text left, image right
        isMobile
            ? _AboutRow2Vertical()
            : const _AboutRow2(),
      ],
    );
  }
}

class _AboutRow1 extends StatelessWidget {
  const _AboutRow1();

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Expanded(child: _PlaceholderImage(color: const Color(0xFF0ea5e9))),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'Más que celulares,\nconfianza',
                    style: TextStyle(
                        fontSize: 32, fontWeight: FontWeight.bold, height: 1.3),
                  ),
                  SizedBox(height: 20),
                  Text('📱 Las mejores marcas en un solo lugar'),
                  SizedBox(height: 8),
                  Text('🚚 Envíos rápidos y seguros'),
                  SizedBox(height: 8),
                  Text('🔒 Compra 100% confiable'),
                  SizedBox(height: 8),
                  Text('💬 Atención personalizada antes y después de tu compra'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutRow1Vertical extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _PlaceholderImage(color: const Color(0xFF0ea5e9), height: 200),
        Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Más que celulares,\nconfianza',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              SizedBox(height: 16),
              Text('📱 Las mejores marcas en un solo lugar'),
              SizedBox(height: 8),
              Text('🚚 Envíos rápidos y seguros'),
              SizedBox(height: 8),
              Text('🔒 Compra 100% confiable'),
              SizedBox(height: 8),
              Text('💬 Atención personalizada antes y después de tu compra'),
            ],
          ),
        ),
      ],
    );
  }
}

class _AboutRow2 extends StatelessWidget {
  const _AboutRow2();

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(48),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Tu próximo celular,\nal mejor precio',
                    style: TextStyle(
                        fontSize: 32, fontWeight: FontWeight.bold, height: 1.3),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Encuentra las mejores marcas, precios justos y entrega segura en un solo lugar.',
                    style: TextStyle(fontSize: 15),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text('Comprar ahora'),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text('Ver marcas',
                            style: TextStyle(color: Colors.black)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(child: _PlaceholderImage(color: const Color(0xFF0284c7))),
        ],
      ),
    );
  }
}

class _AboutRow2Vertical extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Tu próximo celular,\nal mejor precio',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              const Text(
                  'Encuentra las mejores marcas, precios justos y entrega segura en un solo lugar.'),
              const SizedBox(height: 20),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Comprar ahora'),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton(
                    onPressed: () {},
                    child: const Text('Ver marcas',
                        style: TextStyle(color: Colors.black)),
                  ),
                ],
              ),
            ],
          ),
        ),
        _PlaceholderImage(color: const Color(0xFF0284c7), height: 200),
      ],
    );
  }
}

// ── CTA section ──────────────────────────────────────────────────────────────

class _CtaSection extends StatelessWidget {
  const _CtaSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Estrena celular hoy mismo',
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            'Las mejores marcas, al mejor precio.',
            style: TextStyle(fontSize: 17),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              padding:
                  const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Ver Catálogo', style: TextStyle(fontSize: 15)),
          ),
        ],
      ),
    );
  }
}

// ── Placeholder image ─────────────────────────────────────────────────────────

class _PlaceholderImage extends StatelessWidget {
  final Color color;
  final double? height;

  const _PlaceholderImage({required this.color, this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height ?? double.infinity,
      color: color.withOpacity(0.15),
      child: Icon(Icons.image_outlined, color: color, size: 60),
    );
  }
}