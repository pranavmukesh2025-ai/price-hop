
                              
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const PriceHopApp());
}

const Color red = Color(0xFFFF1744);
const Color deepRed = Color(0xFFB00020);
const Color bg = Color(0xFF09090D);
const Color surface = Color(0xFF17171F);
const Color cyan = Color(0xFF00E5FF);

class PriceHopApp extends StatelessWidget {
  const PriceHopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Price Hop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: red,
          secondary: cyan,
          surface: surface,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: bg,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: surface,
          hintStyle: const TextStyle(color: Colors.white38),
          labelStyle: const TextStyle(color: Colors.white70),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: red),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: red,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 54),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int page = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const ArcReactor(size: 36),
            const SizedBox(width: 12),
            const Text(
              'PRICE HOP',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      ),
      body: IndexedStack(
        index: page,
        children: const [
          ProductPage(),
          UrlPage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: surface,
        indicatorColor: red.withOpacity(0.20),
        selectedIndex: page,
        onDestinationSelected: (value) {
          setState(() => page = value);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag, color: red),
            label: 'Products',
          ),
          NavigationDestination(
            icon: Icon(Icons.link),
            selectedIcon: Icon(Icons.link, color: red),
            label: 'URL',
          ),
        ],
      ),
    );
  }
}

// ---------------- ARC REACTOR ----------------

class ArcReactor extends StatefulWidget {
  final double size;

  const ArcReactor({super.key, this.size = 80});

  @override
  State<ArcReactor> createState() => _ArcReactorState();
}

class _ArcReactorState extends State<ArcReactor>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return CustomPaint(
          size: Size.square(widget.size),
          painter: ReactorPainter(controller.value),
        );
      },
    );
  }
}

class ReactorPainter extends CustomPainter {
  final double angle;

  ReactorPainter(this.angle);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final glow = Paint()
      ..color = cyan.withOpacity(0.16)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);

    canvas.drawCircle(center, radius * 0.9, glow);

    final outer = Paint()
      ..color = red
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * 0.12;

    canvas.drawCircle(center, radius * 0.82, outer);

    final ring = Paint()
      ..color = cyan
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * 0.08;

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle * 6.28);

    for (int i = 0; i < 6; i++) {
      canvas.rotate(6.28 / 6);
      canvas.drawLine(
        Offset(0, -radius * 0.5),
        Offset(0, -radius * 0.75),
        ring,
      );
    }

    canvas.restore();

    final core = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white,
          cyan,
          const Color(0xFF007BFF),
        ],
      ).createShader(
        Rect.fromCircle(center: center, radius: radius * 0.45),
      );

    canvas.drawCircle(center, radius * 0.42, core);
  }

  @override
  bool shouldRepaint(covariant ReactorPainter oldDelegate) {
    return oldDelegate.angle != angle;
  }
}

// ---------------- SHOPPING LINKS ----------------

class Shop {
  final String name;
  final String logo;
  final String Function(String) search;

  const Shop(this.name, this.logo, this.search);
}

final List<Shop> shops = [
  Shop(
    'Myntra',
    'Fashion',
    (q) => 'https://www.myntra.com/search?q=${Uri.encodeComponent(q)}',
  ),
  Shop(
    'Nykaa',
    'Beauty',
    (q) => 'https://www.nykaa.com/search/result/?q=${Uri.encodeComponent(q)}',
  ),
  Shop(
    'Ajio',
    'Fashion',
    (q) => 'https://www.ajio.com/search/?text=${Uri.encodeComponent(q)}',
  ),
  Shop(
    'Amazon India',
    'Shopping',
    (q) => 'https://www.amazon.in/s?k=${Uri.encodeComponent(q)}',
  ),
  Shop(
    'Flipkart',
    'Shopping',
    (q) => 'https://www.flipkart.com/search?q=${Uri.encodeComponent(q)}',
  ),
  Shop(
    'Google Shopping',
    'Compare',
    (q) => 'https://www.google.com/search?tbm=shop&q=${Uri.encodeComponent(q)}',
  ),
];

Future<void> openLink(
  BuildContext context,
  String link,
) async {
  final uri = Uri.tryParse(link);

  if (uri == null ||
      !uri.hasScheme ||
      (uri.scheme != 'https' && uri.scheme != 'http') ||
      uri.host.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Invalid URL')),
    );
    return;
  }

  try {
    final success = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!success && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open this link')),
      );
    }
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open this link')),
      );
    }
  }
}

// ---------------- PRODUCT SEARCH PAGE ----------------

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final productController = TextEditingController();
  final brandController = TextEditingController();

  String query = '';

  @override
  void dispose() {
    productController.dispose();
    brandController.dispose();
    super.dispose();
  }

  void search() {
    final product = productController.text.trim();
    final brand = brandController.text.trim();

    if (product.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a product name')),
      );
      return;
    }

    setState(() {
      query = '$brand $product'.trim();
    });

    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 12),

        const Center(child: ArcReactor(size: 100)),

        const SizedBox(height: 20),

        const Text(
          'FIND YOUR PRODUCT',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),

        const SizedBox(height: 8),

        const Text(
          'One search. Multiple shopping platforms.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white54),
        ),

        const SizedBox(height: 28),

        TextField(
          controller: brandController,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Brand (optional)',
            prefixIcon: Icon(Icons.branding_watermark),
            hintText: 'Nike, Samsung, Apple...',
          ),
        ),

        const SizedBox(height: 14),

        TextField(
          controller: productController,
          textCapitalization: TextCapitalization.words,
          onSubmitted: (_) => search(),
          decoration: const InputDecoration(
            labelText: 'Product',
            prefixIcon: Icon(Icons.search),
            hintText: 'Shoes, headphones, skincare...',
          ),
        ),

        const SizedBox(height: 18),

        ElevatedButton.icon(
          onPressed: search,
          icon: const Icon(Icons.compare_arrows),
          label: const Text(
            'COMPARE PRODUCTS',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ),

        const SizedBox(height: 28),

        if (query.isNotEmpty) ...[
          Text(
            'SEARCH RESULTS FOR',
            style: TextStyle(
              color: red,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 12),

          ...shops.map((shop) => ShopCard(
                shop: shop,
                query: query,
              )),
        ] else ...[
          const Text(
            'SHOP ACROSS PLATFORMS',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white60,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 12),

          ...shops.map((shop) => ShopCard(
                shop: shop,
                query: '',
              )),
        ],
      ],
    );
  }
}

// ---------------- URL SEARCH PAGE ----------------

class UrlPage extends StatefulWidget {
  const UrlPage({super.key});

  @override
  State<UrlPage> createState() => _UrlPageState();
}

class _UrlPageState extends State<UrlPage> {
  final urlController = TextEditingController();
  final termController = TextEditingController();

  String extracted = '';

  @override
  void dispose() {
    urlController.dispose();
    termController.dispose();
    super.dispose();
  }

  String extractProduct(String url) {
    final uri = Uri.tryParse(url);

    if (uri == null || uri.host.isEmpty) return '';

    String path = uri.pathSegments.join(' ');

    path = path
        .replaceAll(RegExp(r'\.(html|htm|php)$', caseSensitive: false), '')
        .replaceAll(RegExp(r'[-_]+'), ' ')
        .replaceAll(RegExp(r'\b\d{5,}\b'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

    return path;
  }

  void analyze() {
    final raw = urlController.text.trim();
    final uri = Uri.tryParse(raw);

    if (uri == null ||
        !uri.hasScheme ||
        (uri.scheme != 'https' && uri.scheme != 'http') ||
        uri.host.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid product URL')),
      );
      return;
    }

    setState(() {
      extracted = extractProduct(raw);
      termController.text = extracted;
    });

    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 12),

        const Center(child: ArcReactor(size: 90)),

        const SizedBox(height: 20),

        const Text(
          'PRODUCT URL SEARCH',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w900,
          ),
        ),

        const SizedBox(height: 8),

        const Text(
          'Paste a product link to open the original item or search for it elsewhere.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white54),
        ),

        const SizedBox(height: 28),

        TextField(
          controller: urlController,
          keyboardType: TextInputType.url,
          decoration: const InputDecoration(
            labelText: 'Product URL',
            hintText: 'https://www.example.com/product...',
            prefixIcon: Icon(Icons.link),
          ),
        ),

        const SizedBox(height: 14),

        ElevatedButton.icon(
          onPressed: analyze,
          icon: const Icon(Icons.travel_explore),
          label: const Text('ANALYZE URL'),
        ),

        if (extracted.isNotEmpty) ...[
          const SizedBox(height: 24),

          const Text(
            'PRODUCT IDENTIFIER',
            style: TextStyle(
              color: red,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 12),

          TextField(
            controller: termController,
            decoration: const InputDecoration(
              labelText: 'Edit product search term',
              prefixIcon: Icon(Icons.edit),
            ),
          ),

          const SizedBox(height: 16),

          OutlinedButton.icon(
            onPressed: () => openLink(
              context,
              urlController.text.trim(),
            ),
            icon: const Icon(Icons.open_in_browser),
            label: const Text('OPEN ORIGINAL PRODUCT PAGE'),
            style: OutlinedButton.styleFrom(
              foregroundColor: cyan,
              minimumSize: const Size(double.infinity, 52),
              side: const BorderSide(color: cyan),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'SEARCH ON OTHER PLATFORMS',
            style: TextStyle(
              color: red,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 12),

          ...shops.map((shop) => ShopCard(
                shop: shop,
                query: termController.text,
              )),
        ],
      ],
    );
  }
}

// ---------------- SHOP CARD ----------------

class ShopCard extends StatelessWidget {
  final Shop shop;
  final String query;

  const ShopCard({
    super.key,
    required this.shop,
    required this.query,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: surface,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: Colors.white.withOpacity(0.05),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 8,
        ),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: red.withOpacity(0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.shopping_cart_outlined,
            color: red,
          ),
        ),
        title: Text(
          shop.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          shop.logo,
          style: const TextStyle(color: Colors.white38),
        ),
        trailing: const Icon(
          Icons.open_in_new,
          color: cyan,
        ),
        onTap: () {
          if (query.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Search for a product first')),
            );
            return;
          }

          openLink(context, shop.search(query));
        },
      ),
    );
  }
}
