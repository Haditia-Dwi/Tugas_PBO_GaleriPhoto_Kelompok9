/// Model data satu foto. Dipakai oleh semua halaman dan service.
class Photo {
  final int id;
  final String title;
  final String? description; // boleh kosong (null safety)
  final String imageUrl;
// alamat gambar untuk ditampilkan
  final String imagePath;
// lokasi file, dipakai saat menghapus
  final DateTime createdAt;
  const Photo({
    required this.id,
    required this.title,
    this.description,
    required this.imageUrl,
    required this.imagePath,
    required this.createdAt,
  });
  /// Mengubah satu baris tabel (Map) menjadi objek Photo.
  factory Photo.fromMap(Map<String, dynamic> map) {
    return Photo(
      id: (map['id'] as num).toInt(),
      title: map['title'] as String,
      description: map['description'] as String?,
      imageUrl: map['image_url'] as String,
      imagePath: map['image_path'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }
}

/*
class Photo {
  final int? id ;
  final String title;
  final String? description;
  final String category;
  final String imageUrl;
  final DateTime? createdAt;

  Photo({
    this.id,
    required this.title,
    this.description,
    required this.category,
    required this.imageUrl,
    this.createdAt,
});

  factory Photo.fromMap(Map<String, dynamic> map) {
    return Photo(
      id: map['id'] as int?,
      title: map['title'] as String,
      description: map['description'] as String?,
      category: map['category'] as String,
      imageUrl: map['image_url'] as String,
      createdAt: map['created_at'] == null ? null : DateTime.parse(map['created_at'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id' : id,
      'title': title,
      'description': description,
      'category': category,
      'image_url': imageUrl,
      if(createdAt != null) 'created_at': createdAt?.toIso8601String()
    };
  }

}*/
