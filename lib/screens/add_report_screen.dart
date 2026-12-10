import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/lost_item.dart';
import '../providers/lost_item_provider.dart';
import '../services/location_service.dart';
import '../l10n/app_localization.dart';

class AddReportScreen extends StatefulWidget {
  const AddReportScreen({super.key});

  @override
  State<AddReportScreen> createState() => _AddReportScreenState();
}

class _AddReportScreenState extends State<AddReportScreen> {
  final _formKey = GlobalKey<FormState>();
  final _itemNameController = TextEditingController();
  final _descriptionController = TextEditingController();

  bool _isFound = false;
  double _latitude = 0.0;
  double _longitude = 0.0;
  bool _isFetchingLocation = false;
  final LocationService _locationService = LocationService();

  @override
  void dispose() {
    _itemNameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _getLocation() async {
    setState(() {
      _isFetchingLocation = true;
    });

    final pos = await _locationService.getCurrentLocation();

    setState(() {
      _latitude = pos?.latitude ?? LocationService.fallbackLat;
      _longitude = pos?.longitude ?? LocationService.fallbackLng;
      _isFetchingLocation = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Koordinat berhasil diambil: ($_latitude, $_longitude)'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final loc = AppLocalization.of(context);
      final newItem = LostItem(
        id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        itemName: _itemNameController.text.trim(),
        description: _descriptionController.text.trim(),
        isFound: _isFound,
        latitude: _latitude,
        longitude: _longitude,
      );

      await Provider.of<LostItemProvider>(context, listen: false).addItem(newItem);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${loc.translate('reportItem')} Berhasil Disimpan!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalization.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('#085 | ${loc.translate('reportItem')}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Form Laporan Baru (NIM: 085)',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              // Nama Barang Field
              TextFormField(
                controller: _itemNameController,
                decoration: InputDecoration(
                  labelText: loc.translate('itemName'),
                  hintText: loc.translate('enterItemName'),
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.inventory_2),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama barang tidak boleh kosong';
                  }
                  if (!value.contains('085')) {
                    return 'WAJIB mencantumkan NIM 085 (Contoh: "KTM - 085")';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Deskripsi Field
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: loc.translate('description'),
                  hintText: loc.translate('enterDescription'),
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.description),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Deskripsi tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // Status Switch Tile
              Card(
                child: SwitchListTile(
                  title: Text(loc.translate('itemStatus')),
                  subtitle: Text(_isFound ? loc.translate('found') : loc.translate('lost')),
                  value: _isFound,
                  activeThumbColor: Colors.green,
                  secondary: Icon(
                    _isFound ? Icons.check_circle : Icons.error_outline,
                    color: _isFound ? Colors.green : Colors.red,
                  ),
                  onChanged: (val) {
                    setState(() {
                      _isFound = val;
                    });
                  },
                ),
              ),
              const SizedBox(height: 16),
              // LBS Location Card
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.location_on, color: Colors.blue),
                          const SizedBox(width: 8),
                          Text(
                            loc.translate('location'),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text('Latitude: $_latitude'),
                      Text('Longitude: $_longitude'),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          icon: _isFetchingLocation
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Icon(Icons.my_location),
                          label: Text(loc.translate('getCoordinates')),
                          onPressed: _isFetchingLocation ? null : _getLocation,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: Text(
                    loc.translate('submit'),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  onPressed: _submitForm,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
