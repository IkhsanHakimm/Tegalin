import 'package:capstone/model/culinary.dart';
import 'package:capstone/model/store.dart';
import 'package:capstone/pages/chatbot_page.dart';
import 'package:capstone/pages/profile_page.dart';
import 'package:capstone/pages/scanner_page.dart';
import 'package:capstone/pages/detail/culinary_detail.dart';
import 'package:capstone/pages/card/recomendation_card.dart';
import 'package:capstone/services/art_service.dart';
import 'package:capstone/services/culinary_service.dart';
import 'package:capstone/services/session_service.dart';
import 'package:capstone/services/store_service.dart';
import 'package:flutter/material.dart';
import 'package:capstone/model/event.dart';
import 'package:capstone/model/art.dart';
import 'package:capstone/services/event_service.dart';
import 'package:capstone/pages/card/art_card.dart';
import 'package:capstone/widgets/bottom_navbar.dart';
import 'package:capstone/pages/card/upcoming_event_card.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'events_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const EventsPage(),
    const ScannerPage(),
    ChatbotPage(),
    ProfilePage(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  Event? _upcomingEvent;
  Art? _artSection;
  List<Culinary> _culinaryList = [];
  List<Store> storeList = [];
  final CulinaryService _culinaryService = CulinaryService();
  final StoreService _storeService = StoreService();
  final EventService _eventService = EventService();
  final ArtService _artService = ArtService();
  final SessionService _sessionService = SessionService();
  String _username = '';

  // Getter dan setter untuk _upcomingEvent
  Event? get upcomingEvent => _upcomingEvent;
  set upcomingEvent(Event? event) {
    setState(() {
      _upcomingEvent = event;
    });
  }

  // Getter dan setter untuk _culinaryList
  List<Culinary> get culinaryList => _culinaryList;
  set culinaryList(List<Culinary> list) {
    setState(() {
      _culinaryList = list;
    });
  }

  // Getter dan setter untuk storeList
  List<Store> get storeListData => storeList;
  set storeListData(List<Store> list) {
    setState(() {
      storeList = list;
    });
  }

  @override
  void initState() {
    super.initState();
    _fetchEventFromService();
    _fetchCulinaresFromService();
    _fetchStoreFromService();
    _fetchArtFromService();
    _loadUsername();
  }

  Future<void> _fetchEventFromService() async {
    try {
      List<Event> events = await _eventService.fetchEvents();
      if (events.isNotEmpty) {
        setState(() {
          _upcomingEvent = events[0];
        });
      }
    } catch (e) {
      // Menampilkan Snackbar saat terjadi error
      print('Failed to load events: $e');
    }
  }

  // Fungsi untuk mengambil username dari session
  Future<void> _loadUsername() async {
    final userData = await _sessionService.getUser();
    setState(() {
      _username = userData['username'] ?? 'Guest';
    });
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
      if (art.isNotEmpty) {
        setState(() {
          _artSection = art[0];
        });
      }
    } catch (e) {
      // Menampilkan Snackbar saat terjadi error
      print('Failed to load events: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Hai $_username",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Acara Kebudayaan",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                ClipRect(
                  child: SvgPicture.asset(
                    'assets/icons/Menu_Strawberry.svg',
                  ),
                ),
              ],
            ),
            if (_upcomingEvent != null)
              UpcomingEventCard(
                name: _upcomingEvent!.name,
                description: _upcomingEvent!.description,
                imagePath: _upcomingEvent!.imageUrl,
                location: _upcomingEvent!.location,
                time: _upcomingEvent!.time,
                date: _upcomingEvent!.date,
                onTap: () {
                  final homeState =
                      context.findAncestorStateOfType<_HomePageState>();
                  if (homeState != null) {
                    homeState._onTabTapped(1); // Pindah ke tab Events
                  }
                },
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Kesenian",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                ClipRect(
                  child: SvgPicture.asset(
                    'assets/icons/Menu_Strawberry.svg',
                  ),
                ),
              ],
            ),

            ArtCard(
              name: _artSection?.name ?? "Default Name",
              description: _artSection?.description ?? "Default Description",
              imagePath: _artSection?.imageUrl ?? "assets/images/default.png",
              onTap: () {
                final homeState =
                    context.findAncestorStateOfType<_HomePageState>();
                if (homeState != null) {
                  homeState._onTabTapped(1); // Pindah ke tab Events
                }
              },
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Kuliner",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                ClipRect(
                  child: SvgPicture.asset(
                    'assets/icons/Menu_Strawberry.svg',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Menggunakan culinaryList di dalam RecommendationCard
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: _culinaryList.map((culinary) {
                  // Menampilkan kuliner dan store yang relevan
                  List<Store> recommendedStores = culinary.getStore(storeList);
                  return Row(
                    children: [
                      RecommendationCard(
                        imageUrl: culinary.imageUrl,
                        storeName: culinary.name,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CulinaryDetail(
                                culinary: culinary,
                                recommendedStores: recommendedStores,
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(width: 16), // Tambahkan jarak antar kartu
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
