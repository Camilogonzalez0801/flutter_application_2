import 'package:flutter/material.dart';

const Color kPrimaryBlue = Color(0xFF0284c7);
const Color kYellow = Color(0xFFfacc15);
const Color kFooterDark = Color(0xFF0e7aa5);
const Color kFooterDeep = Color(0xFF0b6a8d);

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(112);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Top bar
        Container(
          color: kPrimaryBlue,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              // Logo
              GestureDetector(
                onTap: () => Navigator.pushNamedAndRemoveUntil(
                    context, '/', (route) => false),
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: const Center(
                    child: Text(
                      'TC',
                      style: TextStyle(
                        color: kPrimaryBlue,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Search bar
              Expanded(
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Buscar Productos, Categorías y más',
                            hintStyle: TextStyle(fontSize: 13),
                            border: InputBorder.none,
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.search, size: 20),
                        onPressed: () {},
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(minWidth: 40),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Icons
              const Icon(Icons.notifications, color: kYellow, size: 26),
              const SizedBox(width: 16),
              const Icon(Icons.shopping_cart, color: kYellow, size: 26),
            ],
          ),
        ),
        // Nav bar
        Container(
          color: kPrimaryBlue,
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _navItem(context, 'MARCAS', null),
              const SizedBox(width: 24),
              _navItem(context, 'SAMSUNG', '/samsung'),
              const SizedBox(width: 24),
              _navItem(context, 'IPHONE', '/iphone'),
              const SizedBox(width: 24),
              _navItem(context, 'XIAOMI', '/xiaomi'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _navItem(BuildContext context, String label, String? route) {
    return GestureDetector(
      onTap: route != null ? () => Navigator.pushNamed(context, route) : null,
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 14,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

// ─── Footer ──────────────────────────────────────────────────────────────────

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: kFooterDark,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Wrap(
            spacing: 24,
            runSpacing: 24,
            children: [
              // Logo column
              SizedBox(
                width: 160,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: const Center(
                        child: Text(
                          'TC',
                          style: TextStyle(
                            color: kPrimaryBlue,
                            fontWeight: FontWeight.bold,
                            fontSize: 24,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Redes sociales & Pagos
              SizedBox(
                width: 200,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _footerTitle('Redes sociales'),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _socialIcon(Icons.facebook, 'Facebook'),
                        _socialIcon(Icons.camera_alt, 'Instagram'),
                        _socialIcon(Icons.send, 'Telegram'),
                        _socialIcon(Icons.close, 'X'),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _footerTitle('Medios de Pago'),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      children: const [
                        _PayBadge('Nequi'),
                        _PayBadge('Daviplata'),
                        _PayBadge('Visa'),
                        _PayBadge('GPay'),
                      ],
                    ),
                  ],
                ),
              ),
              _footerColumn('Información', [
                'Catálogo',
                'Promociones',
                'Marcas disponibles',
                'Preguntas frecuentes',
              ]),
              _footerColumn('Servicios', [
                'Celulares originales',
                'Garantía y respaldo',
                'Envíos seguros',
                'Atención personalizada',
              ]),
              _footerColumn('Soporte', [
                'Contacto',
                'Soporte al cliente',
                'Garantía y devoluciones',
                'PQRS',
              ]),
            ],
          ),
        ),
        Container(
          color: kFooterDeep,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: const Text(
            'Todos los derechos reservados Todo Celulares® 2026',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 13),
          ),
        ),
      ],
    );
  }

  Widget _footerTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 15,
      ),
    );
  }

  Widget _socialIcon(IconData icon, String tooltip) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Tooltip(
        message: tooltip,
        child: Icon(icon, color: Colors.white, size: 28),
      ),
    );
  }

  Widget _footerColumn(String title, List<String> items) {
    return SizedBox(
      width: 160,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 10),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: GestureDetector(
                onTap: () {},
                child: Text(
                  item,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    decoration: TextDecoration.none,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PayBadge extends StatelessWidget {
  final String label;
  const _PayBadge(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.white38),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 11),
      ),
    );
  }
}