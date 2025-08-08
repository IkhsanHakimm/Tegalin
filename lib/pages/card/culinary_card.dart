import 'package:flutter/material.dart';

class CulinaryCard extends StatelessWidget {
  final String name;
  final String? description;
  final String imageUrl;
  final VoidCallback onTap;

  const CulinaryCard({
    Key? key,
    required this.name,
    this.description,
    required this.imageUrl,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 12, bottom: 18),
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          children: [
            // Background image
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: _getImageProvider(imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.black.withOpacity(0.5),
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 180),
                      child: Text(
                        name,
                        maxLines: 1,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Dynamic Icons with Texts
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _buildInfoBox(
                          icon: Icons.call,
                          text: "Contact",
                        ),
                        const SizedBox(width: 16),
                        _buildInfoBox(
                          icon: Icons.link,
                          text: "Details",
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to create an info box with icon and text
  Widget _buildInfoBox({required IconData icon, required String text}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 18),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

// Function to return the correct ImageProvider based on the path type
ImageProvider _getImageProvider(String path) {
  if (path.startsWith('http') || path.startsWith('https')) {
    return NetworkImage(path);
  } else {
    return AssetImage(path);
  }
}
