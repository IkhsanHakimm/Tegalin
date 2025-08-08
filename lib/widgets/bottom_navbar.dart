import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      items: [
        _buildNavItem('assets/icons/bottom_navbar/Home.svg',
            'assets/icons/bottom_navbar/Home_bold.svg', 0),
        _buildNavItem('assets/icons/bottom_navbar/Search.svg',
            'assets/icons/bottom_navbar/Search_bold.svg', 1),
        _buildNavItem('assets/icons/bottom_navbar/AddSquare.svg',
            'assets/icons/bottom_navbar/AddSquare.svg', 2),
        _buildNavItem('assets/icons/bottom_navbar/Message.svg',
            'assets/icons/bottom_navbar/message_hover.svg', 3),
        _buildNavItem('assets/icons/bottom_navbar/Profile.svg',
            'assets/icons/bottom_navbar/profile_hover.svg', 4),
      ],
      showSelectedLabels: false,
      showUnselectedLabels: false,
      backgroundColor: Colors.white,
      type: BottomNavigationBarType.fixed,
    );
  }

  BottomNavigationBarItem _buildNavItem(
      String iconOutlinedPath, String iconFilledPath, int index) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.only(
            top: 8, bottom: 12), // Ubah padding sesuai kebutuhan
        child: SvgPicture.asset(
          currentIndex == index ? iconFilledPath : iconOutlinedPath,
          height: 26,
        ),
      ),
      label: '',
    );
  }
}
