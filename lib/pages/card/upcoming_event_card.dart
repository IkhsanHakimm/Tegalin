import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class UpcomingEventCard extends StatelessWidget {
  final String name;
  final String? description;
  final String imagePath;
  final String location;
  final String time;
  final String date;
  final VoidCallback onTap;

  const UpcomingEventCard({
    Key? key,
    required this.name,
    this.description,
    required this.imagePath,
    required this.location,
    required this.time,
    required this.date,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 12, bottom: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            spreadRadius: 0,
            blurRadius: 20, // Increased blur radius
            offset: const Offset(0, 4),
          )
        ],
      ),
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
                    // name
                    Container(
                      width: 228,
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

                    // Dynamic Icons with Texts
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildInfoBox(
                          svgIcon: 'assets/icons/Attachment.svg',
                          text: date,
                        ),
                        _buildInfoBox(
                          svgIcon: 'assets/icons/Time.svg',
                          text: time,
                        ),
                        _buildInfoBox(
                          svgIcon: 'assets/icons/Attachment.svg',
                          text: "details",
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
  Widget _buildInfoBox({required String svgIcon, required String text}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          SvgPicture.asset(
            svgIcon,
            height: 16,
            width: 16,
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }

  // Function to return the correct ImageProvider based on the path type
  ImageProvider _getImageProvider(String path) {
    if (path.startsWith('http') || path.startsWith('https')) {
      return NetworkImage(path);
    } else {
      return AssetImage(path);
    }
  }
}
