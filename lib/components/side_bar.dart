import 'package:ehailing/features/menu/screens/menu_screens.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class SideDrawer extends StatelessWidget {
  const SideDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.orange[50],
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.orange,
                gradient: LinearGradient(
                  colors: [Colors.orange, Colors.orange[800]!],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Text(
                      '🍔',
                      style: const TextStyle(fontSize: 30),
                    ),
                  ),
                  const SizedBox(height: 15),
                  GestureDetector(
                    onTap: () {
                           Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => MenuScreen(),
  ),
);
                    },
                    child: Text(
                      'Hungry Hero!',
                      style: GoogleFonts.lilitaOne(
                        color: Colors.white,
                        fontSize: 24,
                      ),
                    ),
                  ),
                  Text(
                    'VIP Food Explorer',
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            _buildMenuItem(
              icon: Icons.home,
              title: 'Home',
              subtitle: 'Start food journey',
            ),
            _buildMenuItem(
              icon: Icons.restaurant_menu,
              title: 'Menu',
              subtitle: 'Explore all foods',
            ),
            _buildMenuItem(
              icon: Icons.discount,
              title: 'Deals & Offers',
              subtitle: 'Save money, eat more!',
              badge: 'NEW',
            ),
            _buildMenuItem(
              icon: FontAwesomeIcons.clockRotateLeft,
              title: 'Order History',
              subtitle: 'Past food adventures',
            ),
            _buildMenuItem(
              icon: Icons.location_on,
              title: 'Delivery Address',
              subtitle: 'Where food finds you',
            ),
            _buildMenuItem(
              icon: Icons.payments,
              title: 'Payment Methods',
              subtitle: 'Feed card not empty!',
            ),
            _buildMenuItem(
              icon: Icons.help_center,
              title: 'Help & Support',
              subtitle: 'We\'re here for you',
            ),
            const Divider(),
            _buildMenuItem(
              icon: Icons.settings,
              title: 'Settings',
              subtitle: 'Customize your experience',
            ),
            _buildMenuItem(
              icon: Icons.logout,
              title: 'Logout',
              subtitle: 'See you soon!',
              color: Colors.red,
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    '🍽️ "Good food is good mood!" 🍽️',
                    style: GoogleFonts.poppins(
                      fontStyle: FontStyle.italic,
                      color: Colors.orange,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.star, color: Colors.orange, size: 16),
                        const SizedBox(width: 5),
                        Text(
                          'Food Streak: 7 days',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: Colors.orange[800],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    String? badge,
    Color color = Colors.black87,
  }) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Row(
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
          if (badge != null) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                badge,
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ],
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
      ),
      trailing: Icon(Icons.chevron_right, color: color.withOpacity(0.5)),
      onTap: () {

   

      },
    );
  }
}