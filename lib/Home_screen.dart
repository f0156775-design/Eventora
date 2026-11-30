import 'package:flutter/material.dart';

void main() {
  runApp(const EventApp());
}

class EventApp extends StatelessWidget {
  const EventApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF131118),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Color Palette matching the UI
  static const Color bgColor = Color(0xFF131118);
  static const Color cardColor = Color(0xFF1E1C26);
  static const Color borderColor = Color(0xFF2E2B38);
  static const Color goldAccent = Color(0xFFF3C66F);
  static const Color mutedText = Color(0xFF9E9BA8);

  int selectedCategoryIndex = 0;
  int selectedNavIndex = 0;

  final List<String> categories = [
    'All',
    'Conference',
    'Wedding',
    'Party',
    'Networking',
    'Workshop',
  ];

  // --- Navigation Helpers ---
  void _openAllEvents() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AllEventsScreen()),
    );
  }

  void _openCreateEvent() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CreateNewEventScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Section
              _buildHeader(),
              const SizedBox(height: 22),

              // 2. Search Bar
              _buildSearchBar(),
              const SizedBox(height: 26),

              // 3. Categories Section
              _buildSectionHeader('Categories', 'See all', onActionTap: _openAllEvents),
              const SizedBox(height: 14),
              _buildCategoriesList(),
              const SizedBox(height: 26),

              // 4. Upcoming Events Section
              _buildSectionHeader('Upcoming Events', 'See all →', onActionTap: _openAllEvents),
              const SizedBox(height: 14),
              _buildEventCard(
                badgeText: 'Live in 3 days',
                isLiveBadge: true,
                title: 'Design Conference 2024',
                dateTime: 'Oct 28 • 9:00 AM',
                location: 'Metropolitan Hall',
                attendees: '120 attending',
                tag: 'Design • Tech',
                imageUrl:
                    'https://images.unsplash.com/photo-1540575467063-178a50c2df87?auto=format&fit=crop&w=400&q=80',
              ),
              const SizedBox(height: 16),
              _buildEventCard(
                badgeText: 'In 5 days',
                isLiveBadge: false,
                title: 'Product Launch Dinner',
                dateTime: 'Oct 30 • 7:00 PM',
                location: 'Skyline Rooftop',
                attendees: '45 attending',
                tag: 'Networking • Dinner',
                imageUrl:
                    'https://images.unsplash.com/photo-1519671482749-fd09be7ccebf?auto=format&fit=crop&w=400&q=80',
              ),
              const SizedBox(height: 26),

              // 5. Quick Actions Section
              const Text(
                'Quick Actions',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),
              _buildQuickActions(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  // --- Header Widget ---
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Hello Alex,',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.5,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Ready for your next event?',
              style: TextStyle(
                color: mutedText,
                fontSize: 15,
              ),
            ),
          ],
        ),
        // Circular Profile Avatar with Double Ring
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: borderColor, width: 1.5),
          ),
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: cardColor,
              shape: BoxShape.circle,
              border: Border.all(color: goldAccent.withOpacity(0.5), width: 1),
            ),
            alignment: Alignment.center,
            child: const Text(
              'A',
              style: TextStyle(
                color: Color(0xFFD6C7B2),
                fontSize: 20,
                fontFamily: 'Serif',
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // --- Search Bar Widget ---
  Widget _buildSearchBar() {
    return Container(
      height: 52,
      padding: const EdgeInsets.only(left: 16, right: 8),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: mutedText, size: 22),
          const SizedBox(width: 12),
          const Expanded(
            child: TextField(
              style: TextStyle(color: Colors.white, fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Search events, venues, guests...',
                hintStyle: TextStyle(color: mutedText, fontSize: 14),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          // Filter Button
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: goldAccent.withOpacity(0.18),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: goldAccent.withOpacity(0.4)),
            ),
            child: const Icon(
              Icons.tune_rounded,
              color: goldAccent,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }

  // --- Section Title + Action Row ---
  Widget _buildSectionHeader(
    String title,
    String actionText, {
    VoidCallback? onActionTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        GestureDetector(
          onTap: onActionTap,
          child: Text(
            actionText,
            style: const TextStyle(
              color: goldAccent,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  // --- Horizontal Categories List ---
  Widget _buildCategoriesList() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final isSelected = selectedCategoryIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategoryIndex = index;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: BoxDecoration(
                color: isSelected ? goldAccent : cardColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected ? goldAccent : borderColor,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                categories[index],
                style: TextStyle(
                  color: isSelected ? const Color(0xFF131118) : Colors.white70,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  fontSize: 13,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // --- Event Card Widget ---
  Widget _buildEventCard({
    required String badgeText,
    required bool isLiveBadge,
    required String title,
    required String dateTime,
    required String location,
    required String attendees,
    required String tag,
    required String imageUrl,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Image + Status Badge
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  imageUrl,
                  width: 96,
                  height: 112,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 96,
                    height: 112,
                    color: const Color(0xFF2B2836),
                    child: const Icon(Icons.event, color: goldAccent),
                  ),
                ),
              ),
              Positioned(
                top: 6,
                left: 6,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isLiveBadge
                        ? goldAccent
                        : const Color(0xFF1C1A24).withOpacity(0.85),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    badgeText,
                    style: TextStyle(
                      color: isLiveBadge
                          ? const Color(0xFF131118)
                          : Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),

          // Right Event Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                _buildIconText(Icons.calendar_today_outlined, dateTime),
                const SizedBox(height: 6),
                _buildIconText(Icons.location_on, location),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: _buildIconText(Icons.group_outlined, attendees),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: goldAccent.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: goldAccent.withOpacity(0.35)),
                      ),
                      child: Text(
                        tag,
                        style: const TextStyle(
                          color: goldAccent,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconText(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: goldAccent, size: 14),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12.5,
            ),
          ),
        ),
      ],
    );
  }

  // --- Quick Actions Grid ---
  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: _buildActionCard(
            icon: Icons.add_circle_outline,
            title: 'Create Event',
            subtitle: 'Plan new',
            isFilledIcon: false,
            onTap: _openCreateEvent,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionCard(
            icon: Icons.account_circle,
            title: 'Guests',
            subtitle: 'Manage list',
            isFilledIcon: true,
            onTap: _openAllEvents,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildActionCard(
            icon: Icons.account_balance_wallet,
            title: 'Budget',
            subtitle: 'Track spend',
            isFilledIcon: true,
            onTap: _openAllEvents,
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isFilledIcon,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isFilledIcon ? goldAccent : const Color(0xFFD6C7B2),
              size: 28,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: mutedText,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Bottom Navigation Bar ---
  Widget _buildBottomNavBar() {
    final navItems = [
      {'icon': Icons.home_rounded, 'label': 'Home'},
      {'icon': Icons.calendar_month_outlined, 'label': 'Calendar'},
      {'icon': Icons.explore_outlined, 'label': 'Explore'},
      {'icon': Icons.chat_bubble_outline_rounded, 'label': 'Messages'},
      {'icon': Icons.account_circle_outlined, 'label': 'Profile'},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: const BoxDecoration(
        color: Color(0xFF181620),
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
                if (index == 1 || index == 2) {
                  _openAllEvents();
                }
              },
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    navItems[index]['icon'] as IconData,
                    color: isSelected ? goldAccent : mutedText,
                    size: 24,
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

class AllEventsScreen extends StatelessWidget {
  const AllEventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('All Events')),
      body: const Center(child: Text('All Events Screen')),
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