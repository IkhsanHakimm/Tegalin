import 'package:flutter/material.dart';

class SearchBarWidget extends StatefulWidget {
  const SearchBarWidget({Key? key}) : super(key: key);

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  late SearchController _controller;

  @override
  void initState() {
    super.initState();
    // Inisialisasi SearchController
    _controller = SearchController();
  }

  @override
  void dispose() {
    // Jangan lupa dispose controller untuk mencegah memory leak
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SearchAnchor(
      builder: (BuildContext context, SearchController controller) {
        return Center(
          child: SizedBox(
            width: 450, // Atur panjang search bar
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue, width: 2), // Border
                borderRadius: BorderRadius.circular(50), // Sudut membulat
              ),
              child: SearchBar(
                controller: _controller,
                padding: const MaterialStatePropertyAll<EdgeInsets>(
                    EdgeInsets.symmetric(horizontal: 16.0)),
                onTap: () {
                  _controller.openView(); // Buka view suggestions saat di-tap
                },
                onChanged: (query) {
                  // Buka suggestions view ketika ada input
                  _controller.openView();
                },
                leading: const Icon(Icons.search), // Ikon search
              ),
            ),
          ),
        );
      },
      suggestionsBuilder: (BuildContext context, SearchController controller) {
        // Menampilkan suggestions
        if (controller.text.isEmpty) {
          // Jika tidak ada input, tidak ada saran
          return const [];
        }

        // Membuat list suggestion berdasarkan input
        return List<ListTile>.generate(5, (int index) {
          final String suggestion = 'Suggestion $index';
          return ListTile(
            title: Text(suggestion),
            onTap: () {
              // Tindakan saat salah satu suggestion dipilih
              controller.closeView(suggestion);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('You selected: $suggestion')),
              );
            },
          );
        });
      },
    );
  }
}
