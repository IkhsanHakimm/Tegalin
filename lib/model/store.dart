class Store {
  final String name;
  final String location;
  final String contact;
  final String open;
  final String close;
  final String price;
  final String imageUrl;
  final String category;

  Store({
    required this.name,
    required this.location,
    required this.contact,
    required this.open,
    required this.close,
    required this.price,
    required this.imageUrl,
    required this.category,
  });

  factory Store.fromJson(Map<String, dynamic> json) {
    if (!json.containsKey('name') ||
        !json.containsKey('location') ||
        !json.containsKey('contact') ||
        !json.containsKey('open') ||
        !json.containsKey('close') ||
        !json.containsKey('price') ||
        !json.containsKey('category') ||
        !json.containsKey('image_url')) {
      throw FormatException('Missing required fields in JSON');
    }

    return Store(
      name: json['name'] as String,
      location: json['location'] as String,
      contact: json['contact'] as String,
      open: json['open'] as String,
      close: json['close'] as String,
      price: json['price'] as String,
      category: json['category'] as String,
      imageUrl: json['image_url'] as String,
    );
  }
}
