import 'package:capstone/pages/profile/FAQScreen.dart';
import 'package:capstone/pages/profile/account.dart';
import 'package:capstone/pages/profile/delete_account.dart';
import 'package:capstone/pages/profile/policy_privacy.dart';
import 'package:capstone/pages/profile/security_acc.dart';
import 'package:capstone/pages/profile/feedback.dart';
import 'package:capstone/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfilePage extends StatelessWidget {
  final AuthService _authService = AuthService();

  void handleLogout(BuildContext context) async {
    final result = await _authService.logout();
    if (result['status'] == 'success') {
      // Navigasi ke halaman login
      Navigator.pushReplacementNamed(context, '/login');
    } else {
      // Tampilkan pesan error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message'])),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 50, right: 24, left: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: ListView(
                children: [
                  _buildSectionHeader('Umum'),
                  _buildListTile(
                    context,
                    'Informasi Pribadi',
                    'assets/icons/bottom_navbar/Profile.svg', // Ganti dengan path ikon SVG
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => InformasiPribadiScreen(),
                      ),
                    ),
                  ),
                  _buildListTile(
                    context,
                    'Keamanan akun',
                    'assets/icons/profile_page/Security.svg',
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => KeamananAkunScreen(),
                      ),
                    ),
                  ),
                  _buildSectionHeader('Bantuan dan Dukungan'),
                  _buildListTile(
                    context,
                    'Kebijakan dan Privasi',
                    'assets/icons/profile_page/Verified.svg',
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => KebijakanPrivasiScreen(),
                      ),
                    ),
                  ),
                  _buildListTile(
                    context,
                    'FAQ',
                    'assets/icons/profile_page/Message16.svg',
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FAQScreen(),
                      ),
                    ),
                  ),
                  _buildListTile(
                    context,
                    'Feedback Pengguna',
                    'assets/icons/profile_page/feedback.svg',
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FeedbackPage(),
                      ),
                    ),
                  ),
                  _buildListTile(
                    context,
                    'Delete Akun',
                    'assets/icons/profile_page/user_delete.svg',
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DeleteUserScreen(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        handleLogout(context);
                      },
                      label: Text(
                        "Log out",
                        style: TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromRGBO(
                            0, 56, 197, 1), // Mengubah background menjadi biru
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
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Text(
        title,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildListTile(BuildContext context, String title, String svgIconPath,
      VoidCallback onTap) {
    return Column(
      children: [
        ListTile(
          leading: SvgPicture.asset(
            svgIconPath,
            height: 24, // Sesuaikan ukuran ikon
            width: 24,
          ),
          title: Text(title),
          trailing: Icon(Icons.chevron_right),
          onTap: onTap,
        ),
        Divider(
          thickness: 1,
          height: 0,
          indent: 16,
          endIndent: 16,
          color: Colors.grey.shade300,
        ),
      ],
    );
  }
}
