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

}