import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ArtCard extends StatelessWidget {
  final String name;
  final String description;
  final String imagePath; // Gunakan imagePath
  final VoidCallback onTap; // Tambahkan onTap sebagai paramete

  const ArtCard({
    Key? key,
    required this.name,
    required this.description,
    required this.imagePath,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.only(top: 12, bottom: 12),
        child: Stack(
          children: [
            // Background image
            Container(
              width: 800,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: _getImageProvider(imagePath),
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
                    Container(
                      width: 150,
                      child: // name
                          Text(
                        name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Detail btn
                    Container(
                      decoration: BoxDecoration(
                          color: Color.fromRGBO(0, 56, 197, 1),
                          borderRadius: BorderRadius.circular(50)),
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            "assets/icons/Attachment.svg",
                            height: 20,
                            width: 20,
                          ),
                          SizedBox(
                            width: 12,
                          ),
                          Text(
                            "Read more",
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Colors.white),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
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
