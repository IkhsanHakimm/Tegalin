import 'package:capstone/model/art.dart';
import 'package:capstone/model/culinary.dart';
import 'package:capstone/model/event.dart';
import 'package:capstone/model/store.dart';
import 'package:capstone/model/temple.dart';
import 'package:capstone/pages/card/temple_card.dart';
import 'package:capstone/pages/detail/event_detail.dart';
import 'package:capstone/pages/detail/temple_detail.dart';
import 'package:capstone/services/art_service.dart';
import 'package:capstone/services/culinary_service.dart';
import 'package:capstone/services/event_service.dart';
import 'package:capstone/pages/card/art_card.dart';
import 'package:capstone/pages/card/culinary_card.dart';
import 'package:capstone/pages/detail/culinary_detail.dart';
import 'package:capstone/pages/detail/art_detail.dart';
import 'package:capstone/pages/card/event_card.dart';
import 'package:capstone/services/store_service.dart';
import 'package:capstone/services/temple_service.dart';
import 'package:flutter/material.dart';

class EventsPage extends StatefulWidget {
  const EventsPage({super.key});

  @override
  State<EventsPage> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {
  List<Event> _eventList = [];
  List<Temple> _templeList = [];
  List<Art> _artList = [];
  List<Culinary> _culinaryList = [];
  List<Store> storeList = [];
  final EventService _eventService = EventService();
  final TempleService _templeService = TempleService();
  final CulinaryService _culinaryService = CulinaryService();
  final StoreService _storeService = StoreService();
  final ArtService _artService = ArtService();
  String selectedCategory = 'Event';

  @override
  void initState() {
    super.initState();
    _fetchEventFromService();
    _fetchTempleFromService();
    _fetchArtFromService();
    _fetchCulinaresFromService();
    _fetchStoreFromService();
  }

  Future<void> _fetchEventFromService() async {
    try {
      List<Event> events = await _eventService.fetchEvents();
      setState(() {
        _eventList = events;
      });
    } catch (e) {
      print('Failed to load events: $e');
    }
  }

  Future<void> _fetchTempleFromService() async {
    try {
      List<Temple> temples = await _templeService.fetchTemples();
      setState(() {
        _templeList = temples;
      });
    } catch (e) {
      print('Failed to load events: $e');
    }
  }

  Future<void> _fetchCulinaresFromService() async {
    try {
      List<Culinary> culinaries = await _culinaryService.fetchCulinaries();
      setState(() {
        _culinaryList = culinaries;
      });
    } catch (e) {
      print('Failed to load events: $e');
    }
  }

  Future<void> _fetchStoreFromService() async {
    try {
      List<Store> stores =
          await _storeService.fetchStores(); // Pastikan ada service untuk ini
      setState(() {
        storeList = stores;
      });
    } catch (e) {
      print('Failed to load stores: $e');
    }
  }

  Future<void> _fetchArtFromService() async {
    try {
      List<Art> art = await _artService.fetchArts();
      setState(() {
        _artList = art;
      });
    } catch (e) {
      print('Failed to load events: $e');
    }
  }

  // Fungsi filter untuk item berdasarkan tipe (misalnya Event atau Temple)
  List<dynamic> getFilteredItems() {
    List<dynamic> allItems = [
      ..._eventList,
      ..._templeList,
      ..._culinaryList,
      ..._artList
    ];

    return allItems.where((item) {
      if (selectedCategory == 'Event' && item is Event) {
        return true;
      } else if (selectedCategory == 'Tempat Budaya' && item is Temple) {
        return true;
      } else if (selectedCategory == 'Kuliner' && item is Culinary) {
        return true;
      } else if (selectedCategory == 'Kesenian' && item is Art) {
        return true;
      }
      return false;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 14),
            ClipRRect(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Tombol filter kategori
                    _buildCategoryButton('Event'),
                    const SizedBox(
                      width: 8,
                    ),
                    _buildCategoryButton('Kesenian'),
                    const SizedBox(
                      width: 8,
                    ),
                    _buildCategoryButton('Tempat Budaya'),
                    const SizedBox(
                      width: 8,
                    ),
                    _buildCategoryButton('Kuliner'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView(
                children: getFilteredItems().map((item) {
                  // Periksa kategori dan tipe item untuk menentukan tampilan yang benar
                  if (item is Event) {
                    return EventCard(
                      name: item.name,
                      description: item.description,
                      imagePath: item.imageUrl,
                      location: item.location,
                      time: item.time,
                      date: item.date,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EventDetail(
                              name: item.name,
                              description: item.description,
                              imagePath: item.imageUrl,
                              location: item.location,
                              time: item.time,
                              date: item.date,
                              contact: item.contact,
                            ),
                          ),
                        );
                      },
                    );
                  } else if (item is Temple) {
                    return TempleCard(
                        name: item.name,
                        description: item.description,
                        imagePath: item.imageUrl,
                        location: item.location,
                        open: item.open,
                        close: item.close,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TempleDetail(
                                name: item.name,
                                description: item.description,
                                imagePath: item.imageUrl,
                                location: item.location,
                                open: item.open,
                                close: item.close,
                                contact: item.contact,
                              ),
                            ),
                          );
                        });
                  } else if (item is Culinary) {
                    List<Store> recommendedStores = item.getStore(storeList);
                    print(
                        'Recommended Stores: ${recommendedStores.map((store) => store.name).toList()}');
                    return CulinaryCard(
                        name: item.name,
                        imageUrl: item.imageUrl,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CulinaryDetail(
                                culinary: item,
                                recommendedStores: recommendedStores,
                              ),
                            ),
                          );
                        });
                  } else {
                    return ArtCard(
                      name: item.name,
                      description: item.description,
                      imagePath: item.imageUrl,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ArtDetail(
                              name: item.name,
                              description: item.description,
                              history: item.history,
                              characteristic: item.characteristic,
                              imagePath: item.imageUrl,
                            ),
                          ),
                        );
                      },
                    );
                  }
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi helper untuk membuat tombol kategori
  Widget _buildCategoryButton(String category) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          selectedCategory = category;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: selectedCategory == category
            ? Color.fromRGBO(0, 56, 197, 1)
            : Colors.grey[300],
        padding: const EdgeInsets.symmetric(horizontal: 42),
      ),
      child: Text(
        category,
        style: TextStyle(
          color: selectedCategory == category ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}
