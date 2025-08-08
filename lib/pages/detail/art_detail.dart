import 'package:flutter/material.dart';

class ArtDetail extends StatelessWidget {
  final String name;
  final String description;
  final String history;
  final String characteristic;
  final String imagePath;

  const ArtDetail({
    Key? key,
    required this.name,
    required this.description,
    required this.history,
    required this.characteristic,
    required this.imagePath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Background Image
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: _getImageProvider(imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Content Container
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Close Button
                        Align(
                          alignment: Alignment.topLeft,
                          child: IconButton(
                            iconSize: 30,
                            icon: Icon(Icons.close),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                        // name
                        Center(
                          child: Text(
                            name,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 12,
                        )
                      ],
                    ),

                    const SizedBox(height: 33),
                    // Description Section
                    TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: Color.fromRGBO(0, 56, 197, 1),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Deskripsi",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      description,
                      style: TextStyle(fontSize: 16, color: Colors.black87),
                      textAlign:
                          TextAlign.justify, // center, left, right, start, end
                    ),

                    const Divider(height: 32),
                    // Information Section
                    TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: Color.fromRGBO(0, 56, 197, 1),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Sejarah",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      history,
                      style: TextStyle(fontSize: 16, color: Colors.black87),
                      textAlign:
                          TextAlign.justify, // center, left, right, start, end
                    ),
                    const Divider(height: 32),
                    TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: Color.fromRGBO(0, 56, 197, 1),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Ciri Khas",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      characteristic,
                      style: TextStyle(fontSize: 16, color: Colors.black87),
                      textAlign:
                          TextAlign.justify, // center, left, right, start, end
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

ImageProvider _getImageProvider(String path) {
  if (path.startsWith('http') || path.startsWith('https')) {
    return NetworkImage(path);
  } else {
    return AssetImage(path);
  }
}
