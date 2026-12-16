import 'package:cloud_firestore/cloud_firestore.dart';

class Wishlist {
  final String id;
  final String userId;
  final String title;
  final String? image;
  final bool enableReservations;
  final bool isPublic;
  final List<String> allowedUserIds;
  final DateTime createdAt;

  Wishlist({
    required this.id,
    required this.userId,
    required this.title,
    this.image,
    this.enableReservations = false,
    this.isPublic = true,
    this.allowedUserIds = const [],
    DateTime? createdAt,
}) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
   return {
     'userId' : userId,
     'title' : title,
     'image' : image,
     'enableReservations' : enableReservations,
     'isPublic': isPublic,
     'allowedUserIds': allowedUserIds,
     'createdAt' : Timestamp.fromDate(createdAt),
   };
 }

 factory Wishlist.fromMap(String id, Map<String, dynamic> map) {
    return Wishlist(
        id: id,
        userId: map['userId'] ?? '',
        title: map['title'] ?? '',
        image: map['image'],
        enableReservations: map['enableReservations'] ?? false,
        isPublic: map['isPublic'] ?? true,
        allowedUserIds: List<String>.from(map['allowedUserIds'] ?? const []),
        createdAt: map['createdAt'] != null
            ? (map['createdAt'] as Timestamp).toDate()
            : DateTime.now(),
    );
 }

 Wishlist copyWith({
    String? id,
    String? userId,
    String? title,
    String? image,
    bool? enableReservations,
    bool? isPublic,
    List<String>? allowedUserIds,
    DateTime? createdAt,
}) {
    return Wishlist(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        title: title ?? this.title,
        image: image ?? this.image,
        enableReservations: enableReservations ?? this.enableReservations,
        isPublic: isPublic ?? this.isPublic,
        allowedUserIds: allowedUserIds ?? this.allowedUserIds,
        createdAt: createdAt ?? this.createdAt,
    );
 }
}