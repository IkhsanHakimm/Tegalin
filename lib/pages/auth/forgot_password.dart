import 'package:capstone/pages/auth/otp_verif_reset.dart';
import 'package:flutter/material.dart';
import 'package:capstone/services/auth_service.dart';

class ForgotPasswordPage extends StatefulWidget {
  @override
  _ForgotPasswordPageState createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final AuthService _authService = AuthService();
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  Future<void> _sendResetRequest() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response =
          await _authService.requestPasswordReset(_emailController.text);

      setState(() {
        _isLoading = false;
        if (response.status == "success") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  OtpVerifResetPage(email: _emailController.text),
            ),
          );
        } else {
          _errorMessage = response.message;
        }
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = "An error occurred. Please try again.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lupa Password'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Masukkan email Anda untuk menerima OTP reset password.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide:
                        const BorderSide(color: Color(0xFF0038C5), width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: const BorderSide(
                      color: Colors.grey,
                      width: 2.0,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: const BorderSide(
                      color: Color(0xFF0038C5),
                      width: 2.0,
                    ),
                  ),
                  errorText: _errorMessage),
            ),
            SizedBox(height: 16),
            SizedBox(
              width: 20,
              child: ElevatedButton(
                onPressed: _isLoading
                    ? null
                    : () {
                        if (_emailController.text.isNotEmpty) {
                          _sendResetRequest();
                        } else {
                          setState(() {
                            _errorMessage = 'Email harus dimasukkan';
                          });
                        }
                      },
                style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF0038C5)),
                child: _isLoading
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text('Kirim OTP', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
