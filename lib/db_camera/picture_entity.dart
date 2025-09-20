import 'dart:typed_data';

class PictureEntity {
  int id;
  DateTime createdTime;
  Uint8List image;

  PictureEntity({
    required this.id,
    required this.createdTime,
    required this.image,
  });

  factory PictureEntity.fromJson(Map<String, dynamic> json) {
    return PictureEntity(
      id: json['id'],
      createdTime: DateTime.parse(json['createdTime']),
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdTime': createdTime.toIso8601String(),
      'image': image,
    };
  }
}