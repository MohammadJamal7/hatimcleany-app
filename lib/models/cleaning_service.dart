import 'package:equatable/equatable.dart';

class CleaningService extends Equatable {
  final String id;
  final String name;
  final String description;
  final String? nameAr;
  final String? descriptionAr;
  final double price;
  final String? imageUrl;
  final String category;
  final int durationMinutes;
  final double? averageRating;
  final int reviewCount;
  final bool isActive;
  final DateTime createdAt;

  const CleaningService({
    required this.id,
    required this.name,
    required this.description,
    this.nameAr,
    this.descriptionAr,
    required this.price,
    this.imageUrl,
    required this.category,
    required this.durationMinutes,
    this.averageRating = 0.0,
    this.reviewCount = 0,
    this.isActive = true,
    required this.createdAt,
  });

  CleaningService copyWith({
    String? id,
    String? name,
    String? description,
    String? nameAr,
    String? descriptionAr,
    double? price,
    String? imageUrl,
    String? category,
    int? durationMinutes,
    double? averageRating,
    int? reviewCount,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return CleaningService(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      nameAr: nameAr ?? this.nameAr,
      descriptionAr: descriptionAr ?? this.descriptionAr,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      averageRating: averageRating ?? this.averageRating,
      reviewCount: reviewCount ?? this.reviewCount,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id, name, description, nameAr, descriptionAr, price, imageUrl, category,
    durationMinutes, averageRating, reviewCount, isActive, createdAt
  ];
}
