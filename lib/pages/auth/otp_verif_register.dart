import 'dart:async';

import 'package:flutter/material.dart';
import 'package:capstone/services/auth_service.dart';

class OtpVerifRegisterPage extends StatefulWidget {
  final String email;

  OtpVerifRegisterPage({required this.email});

  @override
  _OtpVerifRegisterPageState createState() => _OtpVerifRegisterPageState();
}

class _OtpVerifRegisterPageState extends State<OtpVerifRegisterPage> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _isResendEnabled = false;
  int _resendTimer = 30; // Waktu tunggu dalam detik
  Timer? _timer;
  final List<TextEditingController> _otpControllers =
      List.generate(6, (_) => TextEditingController());
  final AuthService _authService = AuthService();

  String get _otp =>
      _otpControllers.map((controller) => controller.text).join();

  @override
  void initState() {
    super.initState();
    _startResendTimer(); // Memulai timer saat halaman dibuka
  }

  void _startResendTimer() {
    setState(() {
      _isResendEnabled = false;
      _resendTimer = 30; // Reset waktu tunggu
    });

    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_resendTimer > 0) {
          _resendTimer--;
        } else {
          _isResendEnabled = true;
          timer.cancel();
        }
      });
    });
  }

  void _resendOtp() async {
    setState(() => _isLoading = true);
    try {
      final response = await _authService
          .resendRegisterOtp(widget.email); // Fungsi untuk mengirim ulang OTP
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(response['message'])),
      );
      _startResendTimer(); // Memulai ulang timer setelah OTP dikirim
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to resend OTP: $error')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _verifyOtp() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final response =
            await _authService.verifyRegistrationOTP(widget.email, _otp);

        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(response['message']),
        ));
        setState(() => _isLoading = false);

        if (response['status']) {
          Navigator.pushReplacementNamed(context, '/home');
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(response['message'])),
          );
        }
      } catch (error) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('An error occurred: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Verifikasi OTP Register')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                  'Masukkan otp register yang telah di terima pada email ${widget.email}'),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(6, (index) {
                  return SizedBox(
                    width: 50,
                    child: TextFormField(
                      controller: _otpControllers[index],
                      maxLength: 1,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        counterText: "",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                              color: Color(0xFF0038C5), width: 2),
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
                      ),
                      onChanged: (value) {
                        if (value.isNotEmpty && index < 5) {
                          FocusScope.of(context).nextFocus();
                        } else if (value.isEmpty && index > 0) {
                          FocusScope.of(context).previousFocus();
                        }
                      },
                      validator: (value) =>
                          value!.isEmpty ? 'wajib di isi' : null,
                    ),
                  );
                }),
              ),
              SizedBox(height: 30),
              _isLoading
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _verifyOtp,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF0038C5)),
                      child: Text(
                        'verifikasi OTP',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
              SizedBox(height: 20),
              TextButton(
                onPressed: _isResendEnabled ? _resendOtp : null,
                child: Text(
                  _isResendEnabled
                      ? 'kirim ulang OTP'
                      : 'kirim ulang dalam $_resendTimer detik',
                  style: TextStyle(
                    color: _isResendEnabled ? Color(0xFF0038C5) : Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    _timer?.cancel();
    super.dispose();
  }
}
