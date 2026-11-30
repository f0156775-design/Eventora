import 'package:flutter/material.dart';

void main() {
  runApp(const CreateEventApp());
}

class CreateEventApp extends StatelessWidget {
  const CreateEventApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF100E17),
      ),
      home: const CreateNewEventScreen(),
    );
  }
}

class CreateNewEventScreen extends StatefulWidget {
  const CreateNewEventScreen({super.key});

  @override
  State<CreateNewEventScreen> createState() => _CreateNewEventScreenState();
}

class _CreateNewEventScreenState extends State<CreateNewEventScreen> {
  // Color Palette matching the UI
  static const Color bgDark = Color(0xFF100E17);
  static const Color purpleGlow = Color(0xFF281A3D);
  static const Color fieldFill = Color(0xFF1B1824);
  static const Color borderColor = Color(0xFF342F45);
  static const Color goldLight = Color(0xFFF5D08A);
  static const Color goldMid = Color(0xFFD8A858);
  static const Color goldDark = Color(0xFFB3833B);
  static const Color lavenderChip = Color(0xFF8C7DB5);
  static const Color mutedText = Color(0xFF9691A6);

  final TextEditingController _eventNameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();

  DateTime selectedDate = DateTime(2024, 11, 21);
  TimeOfDay selectedTime = const TimeOfDay(hour: 19, minute: 0);
  int selectedCategoryIndex = 0;
  String? uploadedFileName;

  final List<String> categories = [
    'Conference',
    'Workshop',
    'Party',
    'Gala',
    'Networking',
  ];

  final List<String> _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  final List<String> _weekdays = [
    'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'
  ];

  String _formatDate(DateTime date) {
    final weekday = _weekdays[date.weekday - 1];
    final month = _months[date.month - 1];
    return '$weekday, ${date.day} $month ${date.year}';
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  // --- Navigation Helper ---
  void _navigateToAllEvents() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const AllEventsScreen()),
      );
    }
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: goldMid,
              onPrimary: Color(0xFF100E17),
              surface: Color(0xFF1E1A29),
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != selectedDate) {
      setState(() => selectedDate = picked);
    }
  }

  Future<void> _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: goldMid,
              onPrimary: Color(0xFF100E17),
              surface: Color(0xFF1E1A29),
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != selectedTime) {
      setState(() => selectedTime = picked);
    }
  }

  void _handleUploadTap() {
    setState(() {
      uploadedFileName = 'event_banner_1200x600.jpg';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Cover photo selected (image_picker hook ready)'),
        backgroundColor: Color(0xFF2A2438),
      ),
    );
  }

  void _handleCreateEvent() {
    final title = _eventNameController.text.trim().isEmpty
        ? 'Annual Gala Dinner 2024'
        : _eventNameController.text.trim();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Created "$title" • ${categories[selectedCategoryIndex]} on ${_formatDate(selectedDate)}',
        ),
        backgroundColor: const Color(0xFF2A2438),
      ),
    );
    _navigateToAllEvents();
  }

  @override
  void dispose() {
    _eventNameController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgDark,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomRight,
            colors: [
              bgDark,
              Color(0xFF151120),
              purpleGlow,
            ],
            stops: [0.0, 0.55, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1. Top App Bar
                      _buildTopBar(context),
                      const SizedBox(height: 26),

                      // 2. Event Details Input
                      const Text(
                        'Event Details',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildInputBox(
                        controller: _eventNameController,
                        hintText: 'e.g. Annual Gala Dinner 2024',
                      ),
                      const SizedBox(height: 20),

                      // 3. Date & Time Row
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Date',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                _buildPickerTile(
                                  icon: Icons.calendar_today_outlined,
                                  text: _formatDate(selectedDate),
                                  onTap: _pickDate,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Time',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                _buildPickerTile(
                                  icon: Icons.schedule,
                                  text: _formatTime(selectedTime),
                                  onTap: _pickTime,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // 4. Location Input
                      const Text(
                        'Location',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildInputBox(
                        controller: _locationController,
                        hintText: 'Search venue or address',
                        prefixIcon: Icons.location_on_outlined,
                      ),
                      const SizedBox(height: 22),

                      // 5. Category Chips
                      const Text(
                        'Category',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildCategoryRow(),
                      const SizedBox(height: 24),

                      // 6. Cover Photo Upload Box
                      const Text(
                        'Cover Photo',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildCoverPhotoUploader(),
                    ],
                  ),
                ),
              ),

              // 7. Bottom Primary CTA Button
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
                child: _buildCreateEventButton(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Top Bar ---
  Widget _buildTopBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: _navigateToAllEvents,
              child: const Icon(
                Icons.arrow_circle_left_outlined,
                color: mutedText,
                size: 28,
              ),
            ),
            const SizedBox(width: 14),
            const Text(
              'Create New Event',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Fill event details, date, time, and cover photo.'),
                backgroundColor: Color(0xFF2A2438),
              ),
            );
          },
          child: const Icon(
            Icons.help_outline,
            color: mutedText,
            size: 24,
          ),
        ),
      ],
    );
  }

  // --- Text Input Box ---
  Widget _buildInputBox({
    required TextEditingController controller,
    required String hintText,
    IconData? prefixIcon,
  }) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: fieldFill.withOpacity(0.85),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor, width: 1.2),
      ),
      alignment: Alignment.centerLeft,
      child: Row(
        children: [
          if (prefixIcon != null) ...[
            Icon(prefixIcon, color: mutedText, size: 20),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: TextField(
              controller: controller,
              style: const TextStyle(color: Colors.white, fontSize: 14.5),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: const TextStyle(color: mutedText, fontSize: 14.5),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Date / Time Picker Tile ---
  Widget _buildPickerTile({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: fieldFill.withOpacity(0.85),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor, width: 1.2),
        ),
        child: Row(
          children: [
            Icon(icon, color: mutedText, size: 19),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Horizontal Category Chips ---
  Widget _buildCategoryRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(categories.length, (index) {
          final isSelected = selectedCategoryIndex == index;
          return Padding(
            padding: EdgeInsets.only(right: index < categories.length - 1 ? 10 : 0),
            child: GestureDetector(
              onTap: () => setState(() => selectedCategoryIndex = index),
              child: Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? const LinearGradient(
                          colors: [goldLight, goldMid],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  color: isSelected ? null : lavenderChip.withOpacity(0.62),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: goldMid.withOpacity(0.28),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                alignment: Alignment.center,
                child: Text(
                  categories[index],
                  style: TextStyle(
                    color: isSelected ? const Color(0xFF18141E) : Colors.white,
                    fontSize: 13.5,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // --- Cover Photo Dashed Upload Box ---
  Widget _buildCoverPhotoUploader() {
    return GestureDetector(
      onTap: _handleUploadTap,
      child: CustomPaint(
        painter: _DashedRectPainter(
          color: const Color(0xFF47415C),
          strokeWidth: 1.3,
          gap: 5,
          dash: 6,
          radius: 16,
        ),
        child: Container(
          width: double.infinity,
          height: 168,
          decoration: BoxDecoration(
            color: fieldFill.withOpacity(0.65),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            children: [
              // Subtle sparkle accent on top-right
              const Positioned(
                top: 14,
                right: 16,
                child: Icon(
                  Icons.auto_awesome,
                  color: Color(0xFF655E7D),
                  size: 18,
                ),
              ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Cloud + icon in gold
                    Stack(
                      alignment: Alignment.center,
                      children: const [
                        Icon(
                          Icons.cloud_outlined,
                          color: goldLight,
                          size: 42,
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: 6),
                          child: Icon(
                            Icons.add,
                            color: goldLight,
                            size: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      uploadedFileName ?? 'Upload cover photo',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'PNG, JPG up to 10MB. Recommended 1200×600',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: mutedText,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Gold Gradient Create Event Button ---
  Widget _buildCreateEventButton() {
    return GestureDetector(
      onTap: _handleCreateEvent,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [goldLight, goldMid, goldDark],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: goldMid.withOpacity(0.25),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: const Text(
          'Create Event',
          style: TextStyle(
            color: Color(0xFF15121B),
            fontSize: 17,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }
}

// Custom Painter for Dashed Rounded Border
class _DashedRectPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dash;
  final double gap;
  final double radius;
  _DashedRectPainter({
    required this.color,
    required this.strokeWidth,
    required this.dash,
    required this.gap,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = distance + dash;
        canvas.drawPath(
          metric.extractPath(distance, next.clamp(0, metric.length)),
          paint,
        );
        distance = next + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRectPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.dash != dash ||
        oldDelegate.gap != gap ||
        oldDelegate.radius != radius;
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