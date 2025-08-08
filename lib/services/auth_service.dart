import 'dart:convert';
import 'package:capstone/model/response_model.dart';
import 'package:http/http.dart' as http;
import 'package:capstone/services/session_service.dart';

const String baseUrl = "https://013d-182-2-47-118.ngrok-free.app/auth";

class AuthService {
  final SessionService _sessionService = SessionService();
  final http.Client client;

  AuthService({http.Client? client}) : client = client ?? http.Client();
   // Tambahkan getter untuk sessionService
  SessionService get sessionService => _sessionService;

  // Fungsi untuk handle POST request
  Future<http.Response> _post(
      String endpoint, Map<String, dynamic> body) async {
    return await client.post(
      Uri.parse("$baseUrl/$endpoint"),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
  }

  // Fungsi untuk handle GET request
  Future<http.Response> _get(String endpoint) async {
    return await client.get(
      Uri.parse("$baseUrl/$endpoint"),
      headers: {'Content-Type': 'application/json'},
    );
  }

  // Registrasi
  Future<Map<String, dynamic>> register(
      String username, String email, String password) async {
    final response = await _post("register", {
      'username': username,
      'email': email,
      'password': password,
    });

    if (response.statusCode == 201) {
      ResponseModel res = ResponseModel.fromJson(jsonDecode(response.body));
      return {'status': true, 'message': res.message};
    } else if (response.statusCode == 422) {
      ResponseModel res = ResponseModel.fromJson(jsonDecode(response.body));
      return {'status': false, 'message': res.message};
    } else {
      return {'status': false, 'message': 'Unexpected error occurred.'};
    }
  }

  // Verifikasi OTP untuk registrasi
  Future<Map<String, dynamic>> verifyRegistrationOTP(
      String email, String otp) async {
    final response = await _post("verify_register_otp", {
      'email': email,
      'otp': otp,
    });

    if (response.statusCode == 200) {
      // Respons sukses
      final Map<String, dynamic> responseBody = jsonDecode(response.body);

      if (responseBody["status"] == "success") {
        final token = responseBody["token"];
        final user = responseBody["user"];

        // Simpan token dan data user
        await _sessionService.saveToken(token);
        await _sessionService.saveUser(
          user["id"].toString(),
          user["username"],
          user["email"],
        );

        return {"status": true, "message": responseBody["message"]};
      }
    }

    // Respons gagal (error)
    final Map<String, dynamic> responseBody = jsonDecode(response.body);
    return {
      "status": false,
      "message": responseBody["message"] ?? "Unknown error"
    };
  }
  // Update profil
Future<Map<String, dynamic>> updateProfile(String? username, String? email) async {
  try {
    String? token = await _sessionService.getToken();
    if (token == null) {
      return {'status': false, 'message': 'User not authenticated'};
    }

    // Persiapkan body request
    final body = {};
    if (username != null && username.isNotEmpty) body['username'] = username;
    if (email != null && email.isNotEmpty) body['email'] = email;

    if (body.isEmpty) {
      return {'status': false, 'message': 'No data to update'};
    }

    // Kirim HTTP PUT request ke server
    final response = await http.put(
      Uri.parse("$baseUrl/update-profile"),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(body),
    );

    if (response.headers['content-type']?.contains('application/json') != true) {
      return {'status': false, 'message': 'Invalid response format from server'};
    }

    final data = jsonDecode(response.body);

    // Cek status kode
    if (response.statusCode == 200) {
      await _sessionService.saveUser(
        data['data']['id'].toString(),
        data['data']['username'],
        data['data']['email'],
      );
      return {'status': true, 'message': data['message']};
    } else if (response.statusCode == 422 || response.statusCode == 400) {
      // Penanganan error validasi
      return {
        'status': false,
        'message': data['message'] ?? 'Validation failed',
        'errors': data['errors'] ?? {}
      };
    } else if (response.statusCode == 401) {
      // Token kadaluwarsa atau invalid
      await _sessionService.clearSession();
      return {'status': false, 'message': 'Session expired. Please log in again.'};
    } else {
      return {'status': false, 'message': 'An unexpected error occurred.'};
    }
  } catch (e) {
    return {'status': false, 'message': 'Error updating profile: $e'};
  }
}

  // Lupa password (meminta OTP reset password)
  Future<ResponseModel> requestPasswordReset(String email) async {
    final response = await _post("forgot-password", {'email': email});

    if (response.statusCode == 200 || response.statusCode == 400) {
      return ResponseModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to process request");
    }
  }

  // Verifikasi OTP reset password
  Future<Map<String, dynamic>> verifyResetOTP(String email, String otp) async {
    final response = await _post("verify-reset-otp", {
      'email': email,
      'otp': otp,
    });

    if (response.statusCode == 200) {
      ResponseModel res = ResponseModel.fromJson(jsonDecode(response.body));
      return {'status': true, 'message': res.message};
    } else {
      ResponseModel res = ResponseModel.fromJson(jsonDecode(response.body));
      return {'status': false, 'message': res.message};
    }
  }

  Future<Map<String, dynamic>> resendRegisterOtp(String email) async {
    final url = Uri.parse('$baseUrl/resend_register_otp');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'email': email}),
      );

      if (response.statusCode == 200) {
        return {
          'status': true,
          'message': json.decode(response.body)['message'],
        };
      } else {
        final responseBody = json.decode(response.body);
        return {
          'status': false,
          'message': responseBody['message'] ?? 'Failed to resend OTP',
        };
      }
    } catch (e) {
      return {
        'status': false,
        'message': 'An error occurred: $e',
      };
    }
  }

  Future<Map<String, dynamic>> resendResetOtp(String email) async {
    final url = Uri.parse('$baseUrl/resend-reset-otp');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'email': email}),
      );

      if (response.statusCode == 200) {
        return {
          'status': true,
          'message': json.decode(response.body)['message'],
        };
      } else {
        final responseBody = json.decode(response.body);
        return {
          'status': false,
          'message': responseBody['message'] ?? 'Failed to resend OTP',
        };
      }
    } catch (e) {
      return {
        'status': false,
        'message': 'An error occurred: $e',
      };
    }
  }

  // Reset password setelah OTP diverifikasi
  Future<Map<String, dynamic>> resetPassword(
      String email, String newPassword) async {
    final response = await _post("reset-password", {
      'email': email,
      'new_password': newPassword,
    });
    if (response.statusCode == 200) {
      ResponseModel res = ResponseModel.fromJson(jsonDecode(response.body));
      return {'status': true, 'message': res.message};
    } else {
      ResponseModel res = ResponseModel.fromJson(jsonDecode(response.body));
      return {'status': false, 'message': res.message};
    }
  }

  // Login
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _post("login", {
        'email': email,
        'password': password,
      });

      if (response.statusCode == 200) {
        // Parsing response body
        final responseBody = jsonDecode(response.body);

        // Simpan token dan informasi user
        final token = responseBody['token'];
        final user = responseBody['user'];

        await _sessionService.saveToken(token);
        await _sessionService.saveUser(
          user['id'].toString(),
          user['username'],
          user['email'],
        );

        return {
          'status': true,
          'message': responseBody['message'],
        };
      } else {
        // Parsing error message
        final responseBody = jsonDecode(response.body);
        return {
          'status': false,
          'message': responseBody['message'],
        };
      }
    } catch (e) {
      return {
        'status': false,
        'message': 'An error occurred: $e',
      };
    }
  }

  // Fungsi untuk logout
  Future<Map<String, dynamic>> logout() async {
    try {
      // Ambil token dari SessionService
      String? token = await _sessionService.getToken();
      if (token == null) {
        return {
          'status': 'error',
          'message': 'No token found. User might already be logged out.'
        };
      }

      // Kirim permintaan logout ke server
      final response = await http.post(
        Uri.parse('$baseUrl/logout'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      // Proses respons dari server
      if (response.statusCode == 200) {
        // Hapus sesi lokal
        await _sessionService.clearSession();

        return {
          'status': 'success',
          'message': 'Logged out successfully',
        };
      } else {
        // Jika gagal logout, parsing pesan error
        final errorData = json.decode(response.body);
        return {
          'status': 'error',
          'message': errorData['message'] ?? 'Failed to log out',
        };
      }
    } catch (e) {
      // Tangani error lain (seperti kesalahan koneksi)
      return {
        'status': 'error',
        'message': 'An error occurred while logging out: $e',
      };
    }
  }

  Future<Map<String, dynamic>> resetPasswordLoggedIn(String newPassword) async {
    try {
      final token = await _sessionService.getToken();
      if (token == null) {
        print('Error: Token is null');
        return {'status': false, 'message': 'User not authenticated'};
      }

      final response = await http.post(
        Uri.parse("$baseUrl/reset-password-loggedin"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'new_password': newPassword}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {'status': true, 'message': data['message']};
      } else {
        final data = jsonDecode(response.body);
        return {
          'status': false,
          'message': data['message'] ?? 'Failed to update password'
        };
      }
    } catch (e) {
      print('Error: $e');
      return {'status': false, 'message': 'Unexpected error occurred'};
    }
  }

  // Fungsi untuk delete user
  Future<Map<String, dynamic>> deleteUser() async {
    try {
      final token = await _sessionService.getToken();
      if (token == null) {
        return {'status': false, 'message': 'User not authenticated'};
      }

      final response = await http.delete(
        Uri.parse("$baseUrl/delete-user"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      final data = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return {'status': true, 'message': data['message']};
      } else {
        return {'status': false, 'message': data['message']};
      }
    } catch (e) {
      return {'status': false, 'message': 'Error: $e'};
    }
  }
}
