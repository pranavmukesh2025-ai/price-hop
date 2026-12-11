
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const PriceHopApp());
}

class PriceHopApp extends StatelessWidget {
  const PriceHopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF09090D),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFF1744),
          secondary: Color(0xFF00E5FF),
        ),
        useMaterial3: true,
      ),
      home: const Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home>
    with SingleTickerProviderStateMixin {
  final q = TextEditingController();
  final b = TextEditingController();

  late AnimationController reactor;

  bool searched = false;

  @override
  void initState() {
    super.initState();

    reactor = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
  }

  @override
  void dispose() {
    q.dispose();
    b.dispose();
    reactor.dispose();
    super.dispose();
  }

  Map<String, String> links() {
    final brand = b.text.trim();
    final term = q.text.trim();

    final full =
        Uri.encodeComponent('${brand.isEmpty ? '' : '$brand '}$term');

    final slug =
        '${brand.isEmpty ? '' : '$brand '}$term'
            .toLowerCase()
            .replaceAll(RegExp(r'[^a-z0-9]+'), '-');

    return {
      'Myntra': 'https://www.myntra.com/$slug?rawQuery=$full',
      'Nykaa': 'https://www.nykaa.com/search/result/?q=$full',
      'Ajio': 'https://www.ajio.com/search/?text=$full',
      if (brand.isNotEmpty)
        '$brand Official Website':
            'https://www.google.com/search?q=${Uri.encodeComponent('$brand official website $term buy')}',
    };
  }

  Future<void> openLink(String url) async {
    final uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open link')),
        );
      }
    }
  }

  Widget arcReactor() {
    return AnimatedBuilder(
      animation: reactor,
      builder: (context, child) {
        final glow = 12 + reactor.value * 28;

        return Container(
          width: 190,
          height: 190,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00E5FF).withOpacity(0.25),
                blurRadius: glow,
                spreadRadius: reactor.value * 4,
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 190,
                height: 190,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF555566),
                      Color(0xFF15151F),
                      Color(0xFF777788),
                    ],
                  ),
                  border: Border.all(
                    color: const Color(0xFFFF1744),
                    width: 3,
                  ),
                ),
              ),
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF00E5FF),
                    width: 3,
                  ),
                  color: const Color(0xFF101820),
                ),
              ),
              Container(
                width: 105,
                height: 105,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const RadialGradient(
                    colors: [
                      Color(0xFFFFFFFF),
                      Color(0xFF00E5FF),
                      Color(0xFF0077AA),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00E5FF)
                          .withOpacity(0.7),
                      blurRadius: glow,
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.bolt,
                size: 55,
                color: Color(0xFF10151C),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget inputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFFFF1744)),
        filled: true,
        fillColor: const Color(0xFF17171F),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.red),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Color(0xFF383843),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: Color(0xFFFF1744),
            width: 2,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(22),
          children: [
            const SizedBox(height: 15),

            const Row(
              children: [
                Icon(
                  Icons.bolt,
                  color: Color(0xFFFF1744),
                  size: 32,
                ),
                SizedBox(width: 8),
                Text(
                  'PRICE HOP',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            const Text(
              'YOUR SHOPPING. SUPERCHARGED.',
              style: TextStyle(
                color: Color(0xFF00E5FF),
                letterSpacing: 2,
                fontSize: 11,
              ),
            ),

            const SizedBox(height: 30),

            Center(child: arcReactor()),

            const SizedBox(height: 22),

            const Center(
              child: Text(
                'ARC REACTOR ONLINE',
                style: TextStyle(
                  color: Color(0xFF00E5FF),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ),

            const SizedBox(height: 30),

            inputField(
              controller: q,
              label: 'Search product',
              icon: Icons.search,
            ),

            const SizedBox(height: 16),

            inputField(
              controller: b,
              label: 'Brand (optional)',
              icon: Icons.local_offer_outlined,
            ),

            const SizedBox(height: 22),

            SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  if (q.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Enter a product first'),
                      ),
                    );
                    return;
                  }

                  setState(() {
                    searched = true;
                  });

                  reactor.repeat(reverse: true);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF1744),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'COMPARE PRICES',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            if (searched) ...[
              const Text(
                'SHOPPING DESTINATIONS',
                style: TextStyle(
                  color: Color(0xFF00E5FF),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 12),

              ...links().entries.map(
                (e) => Card(
                  color: const Color(0xFF17171F),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: const BorderSide(
                      color: Color(0xFF383843),
                    ),
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.shopping_bag_outlined,
                      color: Color(0xFFFF1744),
                    ),
                    title: Text(
                      e.key,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.open_in_new,
                      color: Color(0xFF00E5FF),
                    ),
                    onTap: () => openLink(e.value),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 30),

            const Center(
              child: Text(
                'POWERED BY PRICE HOP',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 10,
                  letterSpacing: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
