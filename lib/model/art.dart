class Art {
  final String name;
  final String description;
  final String history;
  final String characteristic;
  final String imageUrl;

  Art({
    required this.name,
    required this.description,
    required this.history,
    required this.characteristic,
    required this.imageUrl,
  });

  factory Art.fromJson(Map<String, dynamic> json) {
    if (!json.containsKey('name') ||
        !json.containsKey('description') ||
        !json.containsKey('history') ||
        !json.containsKey('characteristic') ||
        !json.containsKey('image_url')) {
      throw const FormatException('Missing required fields in JSON');
    }

    return Art(
      name: json['name'] as String,
      description: json['description'] as String,
      history: json['history'] as String,
      characteristic: json['characteristic'] as String,
      imageUrl: json['image_url'] as String,
    );
  }
}
