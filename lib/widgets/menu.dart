import 'package:exclusi_chain/screens/auth/login.dart';
import 'package:exclusi_chain/services/api_service.dart';
import 'package:flutter/material.dart';

class MenuWithNav extends StatefulWidget {
  @override
  _MenuWithNavState createState() => _MenuWithNavState();
}

class _MenuWithNavState extends State<MenuWithNav> {
  LogInApiService logInApiService = LogInApiService();
  final GlobalKey _menuKey = GlobalKey(); // Key for positioning

  void _showMenu(BuildContext context, TapDownDetails details) {
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final Offset offset = renderBox.localToGlobal(details.globalPosition);

    showMenu(
      context: context,
      color: Colors.white,
      position: RelativeRect.fromLTRB(offset.dx, offset.dy + 10, offset.dx + 50, offset.dy + 100),
      items: [
        _buildMenuItem("Home", isBold: true),
        _buildMenuItem("Marketplace"),
        _buildMenuItem("Explore"),
        _buildMenuItem("Logout", onClick: () => {logInApiService.logout(),
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginScreen(),), (Route<dynamic> route) => false)}
        ),
      ],
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // Rounded menu
      ),
    );
  }

  PopupMenuItem _buildMenuItem(String text, {bool isBold = false, Function? onClick}) {
    return PopupMenuItem(
      value: text,
      onTap: () => onClick?.call(),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: isBold ? FontWeight.bold : FontWeight.normal, // Bold for selected item
          fontSize: 16,
          color: Colors.black,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (details) => _showMenu(context, details), // Show menu on tap
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.white, // White background
          borderRadius: BorderRadius.circular(4), // Rounded rectangle
        ),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4), // Minimal padding
        child: Icon(
          Icons.menu,
          color: Colors.black,
          size: 24,
        ),
      ),
    );
  }
}
