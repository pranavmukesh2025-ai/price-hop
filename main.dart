import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const MaterialApp(home: Home()));

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final q = TextEditingController(), b = TextEditingController();

  Map<String, String> links() {
    final brand = b.text.trim(), term = q.text.trim();
    final full = Uri.encodeComponent('${brand.isEmpty ? '' : '$brand '}$term');
    final slug = '${brand.isEmpty ? '' : '$brand '}$term'
        .toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-');
    return {
      'Myntra': 'https://www.myntra.com/$slug?rawQuery=$full',
      'Nykaa': 'https://www.nykaa.com/search/result/?q=$full',
      'Ajio': 'https://www.ajio.com/search/?text=$full',
      if (brand.isNotEmpty)
        '$brand official site': 'https://www.google.com/search?q=${Uri.encodeComponent('$brand official website $term buy')}',
    };
  }

  @override
  Widget build(BuildContext c) => Scaffold(
        appBar: AppBar(title: const Text('Price Hop')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          TextField(controller: q, decoration: const InputDecoration(labelText: 'Product')),
          TextField(controller: b, decoration: const InputDecoration(labelText: 'Brand (optional)')),
          const SizedBox(height: 12),
          FilledButton(onPressed: () => setState(() {}), child: const Text('Compare prices')),
          if (q.text.trim().isNotEmpty)
            ...links().entries.map((e) => ListTile(
                  title: Text(e.key),
                  trailing: const Text('Open'),
                  onTap: () => launchUrl(Uri.parse(e.value), mode: LaunchMode.externalApplication),
                )),
        ]),
      );
}
