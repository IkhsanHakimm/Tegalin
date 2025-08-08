class Event {
  final String name;
  final String description;
  final String date;
  final String location;
  final String time;
  final String contact;
  final String imageUrl;

  Event(
      {required this.name,
      required this.description,
      required this.date,
      required this.location,
      required this.time,
      required this.contact,
      required this.imageUrl});

  factory Event.fromJson(Map<String, dynamic> json) {
    if (!json.containsKey('name') ||
        !json.containsKey('description') ||
        !json.containsKey('date') ||
        !json.containsKey('location') ||
        !json.containsKey('time') ||
        !json.containsKey('contact') ||
        !json.containsKey('image_url')) {
      throw const FormatException('Missing required fields in JSON');
    }

    return Event(
      name: json['name'] as String,
      description: json['description'] as String,
      date: json['date'] as String,
      location: json['location'] as String,
      time: json['time'] as String,
      contact: json['contact'] as String,
      imageUrl: json['image_url'] as String,
    );
  }
}
