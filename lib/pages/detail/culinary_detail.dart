import 'package:capstone/model/culinary.dart';
import 'package:capstone/model/store.dart';
import 'package:capstone/pages/card/recomendation_card.dart';
import 'package:capstone/pages/detail/store_detail.dart';
import 'package:flutter/material.dart';

class CulinaryDetail extends StatelessWidget {
  final Culinary culinary;
  final List<Store> recommendedStores;

  CulinaryDetail({
    Key? key,
    required this.culinary,
    required this.recommendedStores,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Background image
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: _getImageProvider(culinary.imageUrl),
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
                        const SizedBox(
                          width: 50,
                        ),
                        // Name
                        Container(
                          width: 200,
                          child: Text(
                            culinary.name,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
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
                      culinary.description,
                      style: TextStyle(fontSize: 16, color: Colors.black87),
                      textAlign: TextAlign.justify,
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
                        "Rekomendasi",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Scroll Horizontal dengan Jarak Antar Rekomendasi Tempat Makan
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: recommendedStores.map((store) {
                          return Row(
                            children: [
                              RecommendationCard(
                                imageUrl: store.imageUrl,
                                storeName: store.name,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          StoreDetail(store: store),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(
                                  width:
                                      16), // Menambahkan ruang kosong di antara setiap RecommendationCard
                            ],
                          );
                        }).toList(),
                      ),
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

  // Function to return the correct ImageProvider based on the path type
}

ImageProvider _getImageProvider(String path) {
  if (path.startsWith('http') || path.startsWith('https')) {
    return NetworkImage(path);
  } else {
    return AssetImage(path);
  }
}
