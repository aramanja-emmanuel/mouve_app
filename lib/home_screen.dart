import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Drawer(), // ☰ Menu Drawer
      body: Stack(
        children: [
          // 🗺 Map background filling the entire screen
          Positioned.fill(
            child: Image.asset(
              'assets/images/map_background.png',
              fit: BoxFit.cover,
            ),
          ),

          // 🧱 Foreground content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ≡ Top Menu Icon
                  Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      icon: const Icon(Icons.menu, color: Colors.black87),
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(height: 10),

                  // 🟣 Toggle Buttons Row ("All" / "Agents")
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF9A0536),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'All',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Text(
                        'Agents',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // 👋 Greeting Texts
                  const Text(
                    'Hello, Anayo',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Get ready to mouve!',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // 🔍 Search Box
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText:
                                  'Where do you want to pick your parcel?',
                              hintStyle: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black54,
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        Icon(Icons.search, color: Colors.grey[700]),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  // 🌍 Map Markers & Central Button
                  Expanded(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // 👩‍🦱 Agent Avatars
                        Positioned(
                          left: 150,
                          top: 20,
                          child: _buildAgent('assets/images/agent1.png'),
                        ),
                        Positioned(
                          left: 40,
                          top: 150,
                          child: _buildAgent('assets/images/agent2.png'),
                        ),
                        Positioned(
                          right: 20,
                          top: 140,
                          child: _buildAgent('assets/images/agent3.png'),
                        ),
                        Positioned(
                          left: 140,
                          bottom: 130,
                          child: _buildAgent('assets/images/agent4.png'),
                        ),

                        // 🎯 Floating Center Button (shifted slightly left)
                        Align(
                          alignment: const Alignment(0.7, 0.3),
                          child: Container(
                            width: 70,
                            height: 70,
                            decoration: const BoxDecoration(
                              color: Color(0xFF9A0536),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 8,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.my_location,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 📱 Bottom Navigation Bar
          Align(
            alignment: Alignment.bottomCenter,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // 🌟 The white nav bar itself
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
                      _BottomNavItem(
                        icon: Icons.home,
                        label: 'Home',
                        showOnlyLabel: true,
                      ),
                      _BottomNavItem(icon: Icons.wallet, label: 'Wallet'),
                    ],
                  ),
                ),

                // 📍 Floating Location Pin above nav bar
                Positioned(
                  top: -30, // pushes icon above bar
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
                        size: 28, // ✅ slightly larger for balance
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

  // 👥 Agent Marker Widget
  static Widget _buildAgent(String imagePath) {
    return Column(
      children: [
        const Icon(Icons.location_pin, color: Colors.red, size: 30),
        ClipOval(
          child: Image.asset(
            imagePath,
            width: 50,
            height: 50,
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}

// ⚙️ Bottom Navigation Item
class _BottomNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final bool isSpecial;
  final bool showOnlyLabel; // ✅ new flag

  const _BottomNavItem({
    required this.icon,
    required this.label,
    this.active = false,      // ✅ fixed default
    this.isSpecial = false,   // ✅ fixed default
    this.showOnlyLabel = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = active ? const Color(0xFF9A0536) : Colors.grey;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (!showOnlyLabel) ...[
          Icon(icon, color: color),
          const SizedBox(height: 4),
        ],
        Text(
          label,
          style: TextStyle(
            color: color,
            fontWeight: active ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
