import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/lost_item.dart';
import '../providers/lost_item_provider.dart';
import '../l10n/app_localization.dart';

class DetailSummaryScreen extends StatelessWidget {
  const DetailSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final item = ModalRoute.of(context)?.settings.arguments as LostItem?;
    final provider = Provider.of<LostItemProvider>(context);
    final loc = AppLocalization.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('#085 | ${loc.translate('summaryTitle')}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (item != null) ...[
              Text(
                'Detail Laporan Barang',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    color: item.isFound ? Colors.green : Colors.red,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              item.itemName,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Chip(
                            avatar: Icon(
                              item.isFound ? Icons.check_circle : Icons.error,
                              color: Colors.white,
                              size: 16,
                            ),
                            label: Text(
                              item.isFound ? loc.translate('found') : loc.translate('lost'),
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            backgroundColor: item.isFound ? Colors.green : Colors.red,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        loc.translate('description'),
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.description,
                        style: const TextStyle(fontSize: 15),
                      ),
                      const Divider(height: 24),
                      Row(
                        children: [
                          const Icon(Icons.location_on, color: Colors.blue),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  loc.translate('location'),
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text('Lat: ${item.latitude}, Lng: ${item.longitude}'),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: item.isFound ? Colors.orange : Colors.green,
                                foregroundColor: Colors.white,
                              ),
                              icon: Icon(item.isFound ? Icons.undo : Icons.check),
                              label: Text(
                                item.isFound
                                    ? 'Ubah ke ${loc.translate('lost')}'
                                    : 'Ubah ke ${loc.translate('found')}',
                              ),
                              onPressed: () {
                                provider.toggleStatus(item.id);
                                Navigator.pop(context);
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),
                            icon: const Icon(Icons.delete),
                            label: Text(loc.translate('delete')),
                            onPressed: () async {
                              await provider.deleteItem(item.id);
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('${item.itemName} Dihapus'),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                                Navigator.pop(context);
                              }
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],

            // Section Rekapitulasi Statistik
            Text(
              loc.translate('summaryTitle'),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Card(
                    color: Colors.red.withAlpha(25),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          const Icon(Icons.error_outline, color: Colors.red, size: 32),
                          const SizedBox(height: 8),
                          Text(loc.translate('totalLost')),
                          Text(
                            '${provider.totalLostCount}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Card(
                    color: Colors.green.withAlpha(25),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          const Icon(Icons.check_circle_outline, color: Colors.green, size: 32),
                          const SizedBox(height: 8),
                          Text(loc.translate('totalFound')),
                          Text(
                            '${provider.totalFoundCount}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Profile Mahasiswa Card
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.badge, color: Theme.of(context).colorScheme.primary),
                        const SizedBox(width: 8),
                        Text(
                          loc.translate('studentProfile'),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 16),
                    const Text('Nama: Nadhif Shoeema Goldist'),
                    const Text('NIM: 20240801085 (Ganjil)'),
                    const Text('Kelas: KH002'),
                    const Text('Paket Ujian: Paket 3 (Set B)'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
