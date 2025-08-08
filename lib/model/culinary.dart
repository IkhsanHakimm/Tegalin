import 'package:capstone/model/store.dart';

class Culinary {
  final String name;
  final String description;
  final String imageUrl; // Ubah menjadi imageUrl

  Culinary({
    required this.name,
    required this.description,
    required this.imageUrl,
  });

  factory Culinary.fromJson(Map<String, dynamic> json) {
    if (!json.containsKey('name') ||
        !json.containsKey('description') ||
        !json.containsKey('image_url')) {
      throw const FormatException('Missing required fields in JSON');
    }

    return Culinary(
      name: json['name'] as String,
      description: json['description'] as String,
      imageUrl: json['image_url'] as String,
    );
  }

  // Menambahkan metode untuk mencocokkan nama hidangan secara langsung
  List<Store> getStore(List<Store> storeList) {
    return storeList.where((store) => store.category == name).toList();
  }
}
