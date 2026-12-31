import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KosFinder Mini',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const KosListPage(),
    );
  }
}

class KosListPage extends StatefulWidget {
  const KosListPage({super.key});

  static const List<_Kos> _kosList = [
    _Kos(
      id: 'melati',
      name: 'Kos Melati',
      location: 'Bandung, Jawa Barat',
      monthlyPrice: 850000,
    ),
    _Kos(
      id: 'kenanga',
      name: 'Kos Kenanga',
      location: 'Jakarta Selatan, DKI Jakarta',
      monthlyPrice: 1500000,
    ),
    _Kos(
      id: 'mawar',
      name: 'Kos Mawar',
      location: 'Yogyakarta, DI Yogyakarta',
      monthlyPrice: 700000,
    ),
    _Kos(
      id: 'anggrek',
      name: 'Kos Anggrek',
      location: 'Surabaya, Jawa Timur',
      monthlyPrice: 1100000,
    ),
    _Kos(
      id: 'cempaka',
      name: 'Kos Cempaka',
      location: 'Semarang, Jawa Tengah',
      monthlyPrice: 950000,
    ),
    _Kos(
      id: 'dahlia',
      name: 'Kos Dahlia',
      location: 'Malang, Jawa Timur',
      monthlyPrice: 650000,
    ),
  ];

  @override
  State<KosListPage> createState() => _KosListPageState();
}

class _KosListPageState extends State<KosListPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  final Set<String> _favoriteKosIds = {};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final normalizedQuery = _searchQuery.trim().toLowerCase();
    final filteredKos = KosListPage._kosList
        .where((kos) => kos.name.toLowerCase().contains(normalizedQuery))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('KosFinder Mini')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Nama kos',
                hintText: 'Cari nama kos',
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                suffixIcon: _searchQuery.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Hapus pencarian',
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      ),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
          Expanded(
            child: filteredKos.isEmpty
                ? const Center(
                    child: Text('Kos tidak ditemukan'),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredKos.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final kos = filteredKos.elementAt(index);
                      final isFavorite = _favoriteKosIds.contains(kos.id);

                      return Card(
                        key: ValueKey(kos.id),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      kos.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: isFavorite
                                        ? 'Hapus dari favorit'
                                        : 'Tambahkan ke favorit',
                                    onPressed: () {
                                      setState(() {
                                        if (isFavorite) {
                                          _favoriteKosIds.remove(kos.id);
                                        } else {
                                          _favoriteKosIds.add(kos.id);
                                        }
                                      });
                                    },
                                    icon: Icon(
                                      isFavorite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: isFavorite ? Colors.red : null,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on_outlined,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(child: Text(kos.location)),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${_formatRupiah(kos.monthlyPrice)} / bulan',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _Kos {
  const _Kos({
    required this.id,
    required this.name,
    required this.location,
    required this.monthlyPrice,
  });

  final String id;
  final String name;
  final String location;
  final int monthlyPrice;
}

String _formatRupiah(int amount) {
  final formattedAmount = amount
      .toString()
      .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => '.');
  return 'Rp $formattedAmount';
}
