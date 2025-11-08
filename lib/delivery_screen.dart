import 'package:flutter/material.dart';
import 'dart:ui';

class DeliveryScreen extends StatefulWidget {
  const DeliveryScreen({super.key});

  @override
  State<DeliveryScreen> createState() => _DeliveryScreenState();
}

class _DeliveryScreenState extends State<DeliveryScreen>
    with SingleTickerProviderStateMixin {
  final GlobalKey pinKey = GlobalKey();
  final GlobalKey buttonKey = GlobalKey();

  Offset pinOffset = Offset.zero;
  Offset buttonOffset = Offset.zero;

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: false);

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) => _findWidgetOffsets());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _findWidgetOffsets() {
    final pinBox = pinKey.currentContext?.findRenderObject() as RenderBox?;
    final buttonBox = buttonKey.currentContext?.findRenderObject() as RenderBox?;

    if (pinBox != null && buttonBox != null) {
      setState(() {
        pinOffset = pinBox.localToGlobal(Offset.zero);
        buttonOffset = buttonBox.localToGlobal(Offset.zero);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Drawer(child: Center(child: Text("Menu Drawer"))),
      body: Stack(
        children: [
          // 🗺 Map background
          Positioned.fill(
            child: Image.asset(
              'assets/images/map_background.png',
              fit: BoxFit.cover,
            ),
          ),

          // 🛣 Animated glowing route line
          if (pinOffset != Offset.zero && buttonOffset != Offset.zero)
            AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return CustomPaint(
                  size: MediaQuery.of(context).size,
                  painter: AnimatedRoutePainter(
                    start: pinOffset,
                    end: buttonOffset,
                    progress: _animation.value,
                  ),
                );
              },
            ),

          // 🍔 Menu icon
          Positioned(
            top: 40,
            left: 20,
            child: Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu, color: Colors.black, size: 30),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
          ),

          // 🧾 Pickup & Delivery info card
          Positioned(
            top: 110,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.circle, color: Colors.green, size: 12),
                      SizedBox(width: 8),
                      Text("Pick Up ",
                          style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold)),
                      Text("Toyota Garden, Epetedo",
                          style: TextStyle(color: Colors.black87)),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: const [
                      Icon(Icons.circle, color: Colors.red, size: 12),
                      SizedBox(width: 8),
                      Text("Delivery ",
                          style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold)),
                      Text("Good is Good Logistics",
                          style: TextStyle(color: Colors.black87)),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 👤 Driver pin and avatar
          Positioned(
            key: pinKey,
            top: 230,
            left: 150,
            child: Column(
              children: const [
                Icon(Icons.location_pin, color: Color(0xFF9A0536), size: 35),
                CircleAvatar(
                  radius: 25,
                  backgroundImage:
                      NetworkImage('https://randomuser.me/api/portraits/men/32.jpg'),
                ),
              ],
            ),
          ),

          // 📍 Floating red button
          Positioned(
            key: buttonKey,
            bottom: 270,
            right: 45,
            child: Container(
              width: 65,
              height: 65,
              decoration: const BoxDecoration(
                color: Color(0xFF9A0536),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                      color: Colors.black26, blurRadius: 8, offset: Offset(0, 4))
                ],
              ),
              child: const Icon(Icons.my_location, color: Colors.white, size: 28),
            ),
          ),

          // 🕒 ETA Box (3 MIN with white street label)
          Positioned(
            bottom: 235,
            left: 120,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF9A0536),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(8),
                      bottomLeft: Radius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "3 MIN",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(8),
                      bottomRight: Radius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Wadowicka Street 2A",
                    style: TextStyle(color: Colors.black, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          // 🚗 Proceed button
          Positioned(
            bottom: 155,
            left: 40,
            right: 40,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9A0536),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () {},
              child: const Text(
                "Proceed",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white),
              ),
            ),
          ),

          // 👤 Small user avatar
          Positioned(
            bottom: 130,
            left: 40,
            child: const CircleAvatar(
              radius: 20,
              backgroundImage:
                  NetworkImage('https://randomuser.me/api/portraits/men/45.jpg'),
            ),
          ),

          // 📍 Floating location pin on top of bottom nav
          Align(
            alignment: Alignment.bottomCenter,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Navigation bar
                Container(
                  height: 70,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, -1),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      _BottomNavItem(icon: Icons.message, label: 'Messages'),
                      _BottomNavItem(icon: Icons.home, label: 'Home', showOnlyLabel: true),
                      _BottomNavItem(icon: Icons.wallet, label: 'Wallet'),
                    ],
                  ),
                ),

                // 📍 Floating pin above navigation bar
                Positioned(
                  top: -30,
                  left: 20,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: Color(0xFF9A0536),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.location_pin,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 🌟 Animated glowing route line painter
class AnimatedRoutePainter extends CustomPainter {
  final Offset start;
  final Offset end;
  final double progress;

  AnimatedRoutePainter({
    required this.start,
    required this.end,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();

    path.moveTo(start.dx + 15, start.dy + 70);
    path.lineTo(start.dx + 15, end.dy - 60);
    path.lineTo(end.dx + 25, end.dy + 25);

    final totalLength = PathMetricsGenerator.totalLength(path);
    final currentLength = totalLength * progress;
    final partialPath =
        PathMetricsGenerator.extractPathUntilLength(path, currentLength);

    final glowPaint = Paint()
      ..color = const Color(0xFF9A0536).withOpacity(0.4)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    final mainPaint = Paint()
      ..color = const Color(0xFF9A0536)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(partialPath, glowPaint);
    canvas.drawPath(partialPath, mainPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

/// Utility class for working with partial paths
class PathMetricsGenerator {
  static double totalLength(Path path) {
    double length = 0;
    for (final metric in path.computeMetrics()) {
      length += metric.length;
    }
    return length;
  }

  static Path extractPathUntilLength(Path path, double length) {
    final result = Path();
    double currentLength = 0;

    for (final metric in path.computeMetrics()) {
      if (currentLength + metric.length < length) {
        result.addPath(metric.extractPath(0, metric.length), Offset.zero);
        currentLength += metric.length;
      } else {
        final remaining = length - currentLength;
        result.addPath(metric.extractPath(0, remaining), Offset.zero);
        break;
      }
    }
    return result;
  }
}

// ⚙️ Reusable BottomNavItem Widget
class _BottomNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool showOnlyLabel;

  const _BottomNavItem({
    required this.icon,
    required this.label,
    this.showOnlyLabel = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = Colors.grey;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (!showOnlyLabel) ...[
          Icon(icon, color: color),
          const SizedBox(height: 4),
        ],
        Text(label, style: TextStyle(color: color)),
      ],
    );
  }
}
