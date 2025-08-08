class Temple {
  final String name;
  final String description;
  final String location;
  final String open;
  final String close;
  final String contact;
  final String imageUrl;

  Temple({
    required this.name,
    required this.description,
    required this.location,
    required this.contact,
    required this.open,
    required this.close,
    required this.imageUrl,
  });

  factory Temple.fromJson(Map<String, dynamic> json) {
    if (!json.containsKey('name') ||
        !json.containsKey('description') ||
        !json.containsKey('location') ||
        !json.containsKey('contact') ||
        !json.containsKey('open') ||
        !json.containsKey('close') ||
        !json.containsKey('image_url')) {
      throw FormatException('Missing required fields in JSON');
    }

    return Temple(
      name: json['name'] as String,
      description: json['description'] as String,
      location: json['location'] as String,
      contact: json['contact'] as String,
      open: json['open'] as String,
      close: json['close'] as String,
      imageUrl: json['image_url'] as String,
    );
  }
}
