import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(seedColor: Colors.teal);
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: colorScheme.outline),
    );
    final focusedInputBorder = inputBorder.copyWith(
      borderSide: BorderSide(color: colorScheme.primary, width: 2),
    );

    return MaterialApp(
      title: 'KosFinder Mini',
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,
        scaffoldBackgroundColor: colorScheme.surface,
        appBarTheme: AppBarTheme(
          backgroundColor: colorScheme.primaryContainer,
          foregroundColor: colorScheme.onPrimaryContainer,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: colorScheme.surface,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: inputBorder,
          enabledBorder: inputBorder,
          focusedBorder: focusedInputBorder,
        ),
      ),
      home: const KosFinderPage(),
    );
  }
}

class Kos {
  const Kos({
    required this.id,
    required this.name,
    required this.monthlyPrice,
    required this.location,
  });

  final int id;
  final String name;
  final int monthlyPrice;
  final String location;
}

const List<Kos> dummyKosList = [
  Kos(
    id: 1,
    name: 'Kos Melati',
    monthlyPrice: 750000,
    location: 'Jl. Mawar No. 12, Yogyakarta',
  ),
  Kos(
    id: 2,
    name: 'Kos Sejahtera',
    monthlyPrice: 900000,
    location: 'Jl. Kaliurang Km. 5, Yogyakarta',
  ),
  Kos(
    id: 3,
    name: 'Kos Harmoni',
    monthlyPrice: 650000,
    location: 'Jl. Gejayan No. 8, Yogyakarta',
  ),
  Kos(
    id: 4,
    name: 'Kos Bintang',
    monthlyPrice: 1200000,
    location: 'Jl. Seturan Raya, Yogyakarta',
  ),
  Kos(
    id: 5,
    name: 'Kos Anggrek',
    monthlyPrice: 800000,
    location: 'Jl. Colombo No. 20, Yogyakarta',
  ),
  Kos(
    id: 6,
    name: 'Kos Puspita',
    monthlyPrice: 700000,
    location: 'Jl. Timoho No. 4, Yogyakarta',
  ),
];

class KosFinderPage extends StatefulWidget {
  const KosFinderPage({super.key});

  @override
  State<KosFinderPage> createState() => _KosFinderPageState();
}

class _KosFinderPageState extends State<KosFinderPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  final Set<int> _favoriteKosIds = {};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchQuery.trim().toLowerCase();
    final filteredKosList = dummyKosList
        .where((kos) => kos.name.toLowerCase().contains(query))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('KosFinder Mini')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari nama kos...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Hapus pencarian',
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                        icon: const Icon(Icons.clear),
                      ),
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: filteredKosList.isEmpty
                  ? const Center(child: Text('Kos tidak ditemukan.'))
                  : ListView.separated(
                      padding: const EdgeInsets.only(bottom: 8),
                      itemCount: filteredKosList.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final kos = filteredKosList[index];
                        return KosCard(
                          kos: kos,
                          isFavorite: _favoriteKosIds.contains(kos.id),
                          onFavoritePressed: () => _toggleFavorite(kos.id),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _toggleFavorite(int kosId) {
    setState(() {
      if (!_favoriteKosIds.add(kosId)) {
        _favoriteKosIds.remove(kosId);
      }
    });
  }
}

class KosCard extends StatelessWidget {
  const KosCard({
    required this.kos,
    required this.isFavorite,
    required this.onFavoritePressed,
    super.key,
  });

  final Kos kos;
  final bool isFavorite;
  final VoidCallback onFavoritePressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      color: colorScheme.surfaceContainerLow,
      elevation: 1,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        title: Text(
          kos.name,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _formatPrice(kos.monthlyPrice),
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 18,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Expanded(child: Text(kos.location)),
                ],
              ),
            ],
          ),
        ),
        trailing: IconButton(
          tooltip: isFavorite ? 'Hapus dari favorit' : 'Tambah ke favorit',
          onPressed: onFavoritePressed,
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Colors.red : null,
          ),
        ),
      ),
    );
  }
}

String _formatPrice(int price) {
  final formattedPrice = price.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => '.',
  );
  return 'Rp$formattedPrice/bulan';
}
