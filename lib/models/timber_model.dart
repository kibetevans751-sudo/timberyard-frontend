class TimberModel {
  final String id;
  final String title;
  final String description;
  final String timberType;
  final String species;
  final double price;
  final int quantityAvailable;
  final String unit;
  final String? grade;
  final String? moistureContent;
  final double? length;
  final double? width;
  final double? thickness;
  final String location;
  final String seller;
  final String sellerName;
  final List<TimberImage> images;
  final double averageRating;
  final int reviewCount;
  final int viewCount;
  final bool isActive;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime updatedAt;

  TimberModel({
    required this.id,
    required this.title,
    required this.description,
    required this.timberType,
    required this.species,
    required this.price,
    required this.quantityAvailable,
    required this.unit,
    this.grade,
    this.moistureContent,
    this.length,
    this.width,
    this.thickness,
    required this.location,
    required this.seller,
    required this.sellerName,
    this.images = const [],
    this.averageRating = 0.0,
    this.reviewCount = 0,
    this.viewCount = 0,
    this.isActive = true,
    this.isFavorite = false,
    required this.createdAt,
    required this.updatedAt,
  });

  String get priceFormatted => 'KES ${price.toStringAsFixed(2)}';
  String get mainImage => images.isNotEmpty ? images.first.image : '';

  factory TimberModel.fromJson(Map<String, dynamic> json) {
    return TimberModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      timberType: json['timber_type'] ?? '',
      species: json['species'] ?? '',
      price: (json['price'] ?? 0.0).toDouble(),
      quantityAvailable: json['quantity_available'] ?? 0,
      unit: json['unit'] ?? 'pieces',
      grade: json['grade'],
      moistureContent: json['moisture_content'],
      length: json['length']?.toDouble(),
      width: json['width']?.toDouble(),
      thickness: json['thickness']?.toDouble(),
      location: json['location'] ?? '',
      seller: json['seller']?.toString() ?? '',
      sellerName: json['seller_name'] ?? '',
      images: json['images'] != null
          ? (json['images'] as List).map((i) => TimberImage.fromJson(i)).toList()
          : [],
      averageRating: (json['average_rating'] ?? 0.0).toDouble(),
      reviewCount: json['review_count'] ?? 0,
      viewCount: json['view_count'] ?? 0,
      isActive: json['is_active'] ?? true,
      isFavorite: json['is_favorite'] ?? false,
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updated_at'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'timber_type': timberType,
      'species': species,
      'price': price,
      'quantity_available': quantityAvailable,
      'unit': unit,
      'grade': grade,
      'moisture_content': moistureContent,
      'length': length,
      'width': width,
      'thickness': thickness,
      'location': location,
      'seller': seller,
    };
  }
}

class TimberImage {
  final String id;
  final String image;
  final bool isPrimary;

  TimberImage({
    required this.id,
    required this.image,
    this.isPrimary = false,
  });

  factory TimberImage.fromJson(Map<String, dynamic> json) {
    return TimberImage(
      id: json['id']?.toString() ?? '',
      image: json['image'] ?? '',
      isPrimary: json['is_primary'] ?? false,
    );
  }
}

class TimberReview {
  final String id;
  final String user;
  final String userName;
  final int rating;
  final String comment;
  final DateTime createdAt;

  TimberReview({
    required this.id,
    required this.user,
    required this.userName,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  factory TimberReview.fromJson(Map<String, dynamic> json) {
    return TimberReview(
      id: json['id']?.toString() ?? '',
      user: json['user']?.toString() ?? '',
      userName: json['user_name'] ?? '',
      rating: json['rating'] ?? 0,
      comment: json['comment'] ?? '',
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
    );
  }
}
