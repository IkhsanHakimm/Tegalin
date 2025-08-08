import 'package:flutter/material.dart';
import 'package:capstone/services/auth_service.dart';

class InformasiPribadiScreen extends StatefulWidget {
  @override
  State<InformasiPribadiScreen> createState() => _InformasiPribadiScreenState();
}

class _InformasiPribadiScreenState extends State<InformasiPribadiScreen> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() async {
    final userData = await _authService.sessionService.getUser();
    setState(() {
      namaController.text = userData['username'] ?? '';
      emailController.text = userData['email'] ?? '';
    });
  }

  void _simpanInformasi() async {
    String username = namaController.text;
    String email = emailController.text;

    // Panggil auth_service untuk update profile
    final result = await _authService.updateProfile(username, email);

    // Tampilkan feedback ke pengguna
    if (result['status']) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message'])),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message'])),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Informasi Pribadi')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: namaController,
              decoration: InputDecoration(
                labelText: 'Nama Lengkap',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 18),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 32),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromRGBO(0, 56, 197, 1)),
                onPressed: () {
                  _simpanInformasi(); // Memanggil fungsi simpan ketika tombol ditekan
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Informasi berhasil disimpan')),
                  );
                },
                child: Text(
                  'Simpan',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
