// lib/main.dart
import 'package:flutter/material.dart';
import 'constants/colors.dart';
import 'widgets/sidebar_menu.dart';
import 'widgets/ai_chat_widget.dart';
import 'widgets/user_info_panel.dart';

void main() {
  runApp(const HealthAIApp());
}

class HealthAIApp extends StatelessWidget {
  const HealthAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: LayoutBuilder(
        builder: (context, constraints) {
          // Jika lebar > 900px → desktop (3 kolom)
          if (constraints.maxWidth > 900) {
            return const DesktopHome();
          } else {
            // Jika ≤ 900px → mobile (full screen chat)
            return const MobileHome();
          }
        },
      ),
    );
  }
}

// === DESKTOP: Sidebar + Chat + Panel User ===
class DesktopHome extends StatelessWidget {
  const DesktopHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Row(
        children: [
          const SidebarMenu(),
          Expanded(child: AiChatWidget()),
          const UserInfoPanel(),
        ],
      ),
    );
  }
}

// === MOBILE / ANDROID: Full screen chat + tombol ☰ ===
class MobileHome extends StatefulWidget {
  const MobileHome({super.key});

  @override
  State<MobileHome> createState() => _MobileHomeState();
}

class _MobileHomeState extends State<MobileHome> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: null,
      drawer: const Drawer(child: SidebarMenu()),
      body: SafeArea(
        child: Stack(
          children: [
            // ✅ Chat memenuhi seluruh layar (aman di dalam SafeArea)
            SizedBox.expand(
              child: AiChatWidget(),
            ),

            // ✅ Tombol ☰ di pojok kiri atas — aman dari notch
            Positioned(
              top: 8,
              left: 8,
              child: Material(
                color: Colors.transparent,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: const Icon(Icons.menu, size: 24, color: Colors.black87),
                  onPressed: () {
                    _scaffoldKey.currentState?.openDrawer();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}