import 'dart:typed_data';

class WorkEntity {
  int id;
  DateTime createdTime;
  Uint8List image;
  String address;
  String content;

  WorkEntity(
      {required this.id,
      required this.createdTime,
      required this.image,
      required this.address,
      required this.content});

  factory WorkEntity.fromJson(Map<String, dynamic> json) {
    return WorkEntity(
      id: json['id'],
      createdTime: DateTime.parse(json['createdTime']),
      image: json['image'],
      address: json['address'],
      content: json['content'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdTime': createdTime.toIso8601String(),
      'image': image,
      'address': address,
      'content': content,
    };
  }
}
