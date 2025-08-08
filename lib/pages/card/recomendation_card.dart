import 'package:flutter/material.dart';

class RecommendationCard extends StatelessWidget {
  final String imageUrl;
  final String storeName;
  final VoidCallback onTap;

  const RecommendationCard({
    Key? key,
    required this.imageUrl,
    required this.storeName,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white, // Warna background kotak teks
          borderRadius: BorderRadius.circular(8), // Sudut membulat
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              spreadRadius: 0,
              blurRadius: 20, // Increased blur radius
              offset: Offset(0, 4),
            )
          ],
        ),
        width: 200, // Lebar tetap untuk card
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Gambar dengan ukuran tetap
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image(
                image: _getImageProvider(imageUrl),
                width: 200, // Sesuaikan lebar dengan card
                height: 120, // Tinggi tetap untuk gambar
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 8),
            // Container untuk teks dengan efek shadow
            Container(
              padding: const EdgeInsets.all(8), // Padding di sekitar teks
              child: Text(
                storeName,
                textAlign: TextAlign.center, // Rata kiri-kanan
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black, // Warna teks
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
