import 'dart:io';
import 'package:capstone/pages/detail/store_detail.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:capstone/services/predict_service.dart';
import 'package:capstone/services/store_service.dart';
import 'package:capstone/model/store.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({Key? key}) : super(key: key);

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final PredictService _predictService =
      PredictService(baseUrl: 'https://013d-182-2-47-118.ngrok-free.app'); // Endpoint Flask
  final StoreService _storeService = StoreService();
  File? _selectedImage;
  String? _predictedLabel;
  bool _isLoading = false;
  List<Store> _recommendedStores = [];

  Future<void> _pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
        _isLoading = true;
      });
      await _predictImage(_selectedImage!);
    } else {
      Navigator.of(context).pop();
    }
  }

  Future<void> _predictImage(File image) async {
    try {
      final result = await _predictService.predict(image);
      setState(() {
        _predictedLabel = result['prediction'];
      });
      await _fetchRecommendedStores();
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> _fetchRecommendedStores() async {
    try {
      if (_predictedLabel != null) {
        final stores = await _storeService.fetchStores();
        setState(() {
          _recommendedStores = stores
              .where((store) =>
                  store.category.toLowerCase() ==
                  _predictedLabel!.toLowerCase())
              .toList();
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error fetching recommendations: $e')),
      );
    }
  }

  void _showImageSourceDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Pilih Sumber Gambar'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text('Kamera'),
                onTap: () {
                  Navigator.of(context).pop();
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: Icon(Icons.photo),
                title: Text('Galeri'),
                onTap: () {
                  Navigator.of(context).pop();
                  _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showImageSourceDialog();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: _isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text(
                    'Memproses gambar...',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            )
          : _buildContent(),
    );
  }

  Widget _buildContent() {
    return Center(
      child: _predictedLabel == null
          ? Text(
              'Tidak ada prediksi yang tersedia',
              style: TextStyle(fontSize: 16, color: Colors.black),
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_selectedImage != null)
                  Image.file(
                    _selectedImage!,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
                SizedBox(height: 16),
                Text(
                  'Hasil Prediksi:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  _predictedLabel!,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'Rekomendasi Tempat Kuliner:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                _recommendedStores.isEmpty
                    ? Text(
                        'Tidak ada rekomendasi yang tersedia',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      )
                    : Expanded(
                        child: ListView.builder(
                          itemCount: _recommendedStores.length,
                          itemBuilder: (context, index) {
                            final store = _recommendedStores[index];
                            return ListTile(
                              leading: Image.network(
                                store.imageUrl,
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              ),
                              title: Text(store.name),
                              subtitle: Text(store.location),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        StoreDetail(store: store),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
              ],
            ),
    );
  }
}
