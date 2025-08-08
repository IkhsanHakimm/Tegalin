import 'package:flutter/material.dart';
import 'package:capstone/services/feedback_service.dart'; // Import service

class FeedbackPage extends StatelessWidget {
  final TextEditingController _feedbackController = TextEditingController();
  final FeedbackService _feedbackService = FeedbackService(); // Instance FeedbackService

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Feedback Pengguna"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // TextField untuk kritik dan saran
            Text(
              "Berikan Kritik dan Saran Anda",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            TextField(
              controller: _feedbackController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Tuliskan kritik dan saran Anda di sini...",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),

            // Tombol Kirim dengan FeedbackService
            ElevatedButton(
              onPressed: () async {
                String feedback = _feedbackController.text;
                if (feedback.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Harap isi kritik dan saran terlebih dahulu")),
                  );
                } else {
                  // Kirim feedback menggunakan service
                  bool success = await _feedbackService.sendFeedback(feedback);
                  if (success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Terima kasih atas masukan Anda!")),
                    );
                    _feedbackController.clear(); // Hapus teks setelah berhasil
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Gagal mengirim masukan. Coba lagi nanti.")),
                    );
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromRGBO(
                            0, 56, 197, 1),
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                "Kirim",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
