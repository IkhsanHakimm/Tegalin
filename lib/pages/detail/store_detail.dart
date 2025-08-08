import 'package:capstone/model/store.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StoreDetail extends StatelessWidget {
  final Store store;

  StoreDetail({Key? key, required this.store}) : super(key: key);

  void _launchWhatsApp(String contact) async {
    final Uri whatsappUrl = Uri.parse("https://wa.me/$contact");

    if (await canLaunchUrl(whatsappUrl)) {
      await launchUrl(whatsappUrl);
    } else {
      throw "Could not launch $whatsappUrl";
    }
  }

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
                image: _getImageProvider(store.imageUrl),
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
                        Container(
                          child: // name
                              Text(
                            textAlign: TextAlign.center,
                            store.name,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16,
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
                        "Informasi",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        SvgPicture.asset('assets/icons/Calender1.svg'),
                        const SizedBox(width: 8),
                        Text("Jam Operasional"),
                        const Spacer(),
                        Text("${store.open} - ${store.close}"),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        SvgPicture.asset('assets/icons/Wallet.svg'),
                        const SizedBox(width: 8),
                        Text("Harga"),
                        const Spacer(),
                        Text(store.price),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment
                          .start, // Memastikan konten rata atas
                      children: [
                        Icon(Icons.location_on,
                            color: Color.fromRGBO(0, 56, 197, 1)),
                        const SizedBox(width: 8),
                        Text("Lokasi"),
                        const Spacer(),
                        Expanded(
                          child: Text(
                            store.location,
                            textAlign: TextAlign
                                .justify, // Membuat teks rata kiri-kanan
                            softWrap: true, // Mengizinkan pembungkusan teks
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    // Contact Person Button
                    Center(
                      child: ElevatedButton.icon(
                        onPressed: () => _launchWhatsApp(store.contact),
                        icon: Icon(Icons.phone, color: Colors.white),
                        label: Text(
                          "Contact Person",
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromRGBO(0, 56, 197,
                              1), // Mengubah background menjadi biru
                          padding: const EdgeInsets.symmetric(
                              vertical: 16, horizontal: 32),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                      ),
                    ),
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