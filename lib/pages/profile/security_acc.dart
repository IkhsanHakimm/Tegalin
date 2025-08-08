import 'package:flutter/material.dart';
import 'package:capstone/services/auth_service.dart';

class KeamananAkunScreen extends StatelessWidget {
  // Membuat controller untuk password dan konfirmasi password
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final AuthService _authService = AuthService(); // Instance AuthService

  // Fungsi untuk memeriksa apakah password dan konfirmasi password cocok
  void _cekPassword(BuildContext context) async {
    if (_passwordController.text == _confirmPasswordController.text) {
      // Memanggil service untuk mengubah password
      final response = await _authService.resetPasswordLoggedIn(
        _passwordController.text,
      );

      // Menampilkan pesan berdasarkan respons
      if (response['status']) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response['message'])),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response['message'])),
        );
      }
    } else {
      // Password tidak cocok
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Konfirmasi kata sandi tidak cocok')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Keamanan Akun')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ubah Kata Sandi',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Untuk keamanan akun, gunakan kata sandi yang unik dan sulit ditebak.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),

            // TextField untuk Password
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),

            // TextField untuk Konfirmasi Password
            TextField(
              controller: _confirmPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Konfirmasi Password',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromRGBO(0, 56, 197, 1)),
              onPressed: () {
                _cekPassword(context); // Memanggil fungsi cekPassword
              },
              child: Text(
                'Ubah Kata Sandi',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}