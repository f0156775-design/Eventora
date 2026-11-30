import 'package:flutter/material.dart';

void main() {
  runApp(const EventoraApp());
}

class EventoraApp extends StatelessWidget {
  const EventoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121017),
      ),
      home: const AllEventsScreen(),
    );
  }
}

class AllEventsScreen extends StatefulWidget {
  const AllEventsScreen({super.key});

  @override
  State<AllEventsScreen> createState() => _AllEventsScreenState();
}

class _AllEventsScreenState extends State<AllEventsScreen> {
  // Exact Color Palette from UI
  static const Color bgColor = Color(0xFF121017);
  static const Color cardColor = Color(0xFF211F29);
  static const Color borderColor = Color(0xFF33303E);
  static const Color goldAccent = Color(0xFFE5BE67);
  static const Color mutedText = Color(0xFF9E9BA8);

  int selectedFilterIndex = 0;
  int selectedNavIndex = 0;
  String searchQuery = '';

  final List<String> filters = ['All', 'Upcoming', 'Past'];

  final List<Map<String, dynamic>> events = [
    {
      'day': '12',
      'month': 'OCT',
      'title': 'Luxe Networking Gala',
      'location': 'Grand Ballroom, Downtown • 7:00 PM',
      'guests': '1.2k guests attending',
      'category': 'Networking',
      'isInlineTag': true,
      'status': 'Upcoming',
      'image':
          'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=400&q=80',
    },
    {
      'day': '20',
      'month': 'OCT',
      'title': 'Modern Art Exhibition',
      'location': 'The Gallery Loft • 6:30 PM',
      'guests': '856 guests attending',
      'category': 'Art & Culture',
      'isInlineTag': false,
      'status': 'Upcoming',
      'image':
          'https://images.unsplash.com/photo-1536924940846-227afb31e2a5?auto=format&fit=crop&w=400&q=80',
    },
    {
      'day': '05',
      'month': 'NOV',
      'title': 'Wine & Dine Summit',
      'location': 'Riverside Manor • 8:00 PM',
      'guests': '2.4k guests attending',
      'category': 'Food & Dining',
      'isInlineTag': false,
      'status': 'Past',
      'image':
          'https://images.unsplash.com/photo-1510812431401-41d2bd2722f3?auto=format&fit=crop&w=400&q=80',
    },
  ];

  // --- Navigation Helpers ---
  void _openCreateEvent() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CreateNewEventScreen()),
    );
  }

  void _openHomeScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Filter logic for Tabs & Search Bar
    final filteredEvents = events.where((event) {
      final matchesTab = selectedFilterIndex == 0 ||
          event['status'] == filters[selectedFilterIndex];
      final matchesSearch = event['title']
              .toString()
              .toLowerCase()
              .contains(searchQuery.toLowerCase()) ||
          event['location']
              .toString()
              .toLowerCase()
              .contains(searchQuery.toLowerCase());
      return matchesTab && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. Top Header (Brand, Title, Notification, Avatar)
                    _buildHeader(),
                    const SizedBox(height: 20),

                    // 2. Search Bar
                    _buildSearchBar(),
                    const SizedBox(height: 20),

                    // 3. Filter Pills (All, Upcoming, Past)
                    _buildFilterPills(),
                    const SizedBox(height: 20),

                    // 4. Event Cards List
                    ...filteredEvents.map((event) => Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: _buildEventCard(event),
                        )),

                    // Extra space so FloatingActionButton doesn't hide last card
                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // 5. Gold Floating Action Button (+)
      floatingActionButton: SizedBox(
        width: 58,
        height: 58,
        child: FloatingActionButton(
          onPressed: _openCreateEvent,
          backgroundColor: goldAccent,
          elevation: 6,
          shape: const CircleBorder(),
          child: const Icon(
            Icons.add,
            color: Color(0xFF121017),
            size: 30,
          ),
        ),
      ),

      // 6. Bottom Navigation Bar
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  // --- Header Widget ---
  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Eventora',
              style: TextStyle(
                color: Color(0xFFD6C7B2),
                fontSize: 13,
                fontFamily: 'Serif',
              ),
            ),
            SizedBox(height: 2),
            Text(
              'All Events',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontFamily: 'Serif',
                fontWeight: FontWeight.w500,
                letterSpacing: -0.5,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'E V E N T O R A',
              style: TextStyle(
                color: Color(0xFFC5A875),
                fontSize: 10,
                fontWeight: FontWeight.w600,
                letterSpacing: 2.2,
              ),
            ),
          ],
        ),
        Row(
          children: [
            // Notification Bell Button
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: borderColor),
              ),
              child: const Icon(
                Icons.notifications,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            // User Profile Avatar
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: borderColor, width: 1.5),
                image: const DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=200&q=80',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // --- Search Bar Widget ---
  Widget _buildSearchBar() {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: mutedText, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              onChanged: (value) => setState(() => searchQuery = value),
              style: const TextStyle(color: Colors.white, fontSize: 14),
              decoration: const InputDecoration(
                hintText: 'Search events, venues, guests...',
                hintStyle: TextStyle(color: mutedText, fontSize: 14),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Filter Pills Row ---
  Widget _buildFilterPills() {
    return Row(
      children: List.generate(filters.length, (index) {
        final isSelected = selectedFilterIndex == index;
        return Padding(
          padding: EdgeInsets.only(right: index < filters.length - 1 ? 12 : 0),
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedFilterIndex = index;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? goldAccent
                    : const Color(0xFF282630),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isSelected
                      ? goldAccent
                      : (index == 1
                          ? goldAccent.withOpacity(0.45)
                          : borderColor),
                ),
              ),
              child: Text(
                filters[index],
                style: TextStyle(
                  color: isSelected
                      ? const Color(0xFF121017)
                      : (index == 1 ? const Color(0xFFD6C7B2) : mutedText),
                  fontWeight: FontWeight.w600,
                  fontSize: 13.5,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  // --- Event Card Widget ---
  Widget _buildEventCard(Map<String, dynamic> event) {
    final bool isInlineTag = event['isInlineTag'] as bool;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left Image + Gold Date Badge
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network(
                  event['image'],
                  width: 102,
                  height: 112,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 102,
                    height: 112,
                    color: const Color(0xFF2E2B38),
                    child: const Icon(Icons.event, color: goldAccent),
                  ),
                ),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  decoration: BoxDecoration(
                    color: goldAccent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      Text(
                        event['day'],
                        style: const TextStyle(
                          color: Color(0xFF121017),
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          height: 1.0,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        event['month'],
                        style: const TextStyle(
                          color: Color(0xFF121017),
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          height: 1.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),

          // Right Event Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event['title'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 7),
                Row(
                  children: [
                    const Icon(Icons.location_on, color: mutedText, size: 14),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        event['location'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFFC2BFC9),
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                if (isInlineTag)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: _buildGuestsRow(event['guests']),
                      ),
                      const SizedBox(width: 6),
                      _buildCategoryBadge(event['category']),
                    ],
                  )
                else ...[
                  _buildGuestsRow(event['guests']),
                  const SizedBox(height: 8),
                  _buildCategoryBadge(event['category']),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuestsRow(String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.group, color: Color(0xFFC2BFC9), size: 14),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFFC2BFC9),
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: goldAccent,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF121017),
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  // --- Bottom Navigation Bar ---
  Widget _buildBottomNavBar() {
    final navItems = [
      {'icon': Icons.home_rounded, 'label': 'Home'},
      {'icon': Icons.explore_outlined, 'label': 'Explore'},
      {'icon': Icons.confirmation_number, 'label': 'Tickets'},
      {'icon': Icons.bookmark, 'label': 'Saved'},
      {'icon': Icons.person, 'label': 'Profile'},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: const BoxDecoration(
        color: Color(0xFF191721),
        border: Border(top: BorderSide(color: borderColor, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(navItems.length, (index) {
            final isSelected = selectedNavIndex == index;
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedNavIndex = index;
                });
                if (index == 0) {
                  _openHomeScreen();
                }
              },
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    navItems[index]['icon'] as IconData,
                    color: isSelected ? goldAccent : mutedText,
                    size: 23,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    navItems[index]['label'] as String,
                    style: TextStyle(
                      color: isSelected ? goldAccent : mutedText,
                      fontSize: 11,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}

class CreateNewEventScreen extends StatelessWidget {
  const CreateNewEventScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create New Event')),
      body: const Center(child: Text('Create New Event Screen')),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: const Center(child: Text('Home Screen')),
    );
  }
}