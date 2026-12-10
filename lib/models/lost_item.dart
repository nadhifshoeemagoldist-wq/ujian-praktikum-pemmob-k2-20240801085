class LostItem {
  final int id;
  final String itemName;
  final String description;
  final bool isFound;
  final double latitude;
  final double longitude;

  LostItem({
    required this.id,
    required this.itemName,
    required this.description,
    required this.isFound,
    required this.latitude,
    required this.longitude,
  });

  factory LostItem.fromJson(Map<String, dynamic> json) {
    return LostItem(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      itemName: json['itemName'] ?? json['name'] ?? 'Barang Tanpa Nama',
      description: json['description'] ?? json['body'] ?? 'Tidak ada deskripsi',
      isFound: json['isFound'] ?? false,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'itemName': itemName,
      'description': description,
      'isFound': isFound,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  LostItem copyWith({
    int? id,
    String? itemName,
    String? description,
    bool? isFound,
    double? latitude,
    double? longitude,
  }) {
    return LostItem(
      id: id ?? this.id,
      itemName: itemName ?? this.itemName,
      description: description ?? this.description,
      isFound: isFound ?? this.isFound,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}
