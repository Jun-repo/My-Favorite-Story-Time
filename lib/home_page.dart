// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFF0F2C36), // dark teal base
      body: Stack(
        children: [
          // Background image + dim overlay
          Positioned.fill(
            child: Image.asset(
              'assets/images/HOMGE_PAGE_COVER.jpg',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.4)),
          ),

          // Main content
          Column(
            children: [
              // ===== TOP BAR =====
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    // Logo
                    Image.asset(
                      'assets/icons/MY_FAVORITE_STORY_TIME_LOGO.png',
                      width: 50,
                      height: 50,
                    ),
                    const SizedBox(width: 8),
                    // Search box
                    Expanded(
                      child: Container(
                        height: 40,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: const [
                            Icon(Icons.search, color: Colors.white),
                            SizedBox(width: 8),
                            Text(
                              'Search',
                              style: TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Coins
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        '0000100 ★',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Avatar
                    const CircleAvatar(
                      radius: 22,
                      backgroundImage: AssetImage(
                        'assets/images/kids_profile.jpg',
                      ),
                    ),
                  ],
                ),
              ),

              // ===== CATEGORY TABS =====
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    _CategoryButton(label: 'ALL(20)'),
                    _CategoryButton(label: 'NEW'),
                    _CategoryButton(label: 'FEATURES'),
                    _CategoryButton(label: 'CATEGORY'),
                    _CategoryButton(label: 'AUTHOR'),
                  ],
                ),
              ),

              // ===== BOOK CARDS =====
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: const [
                      _BookCard(
                        title: 'Si Prinsipe Hiro',
                        image: 'assets/images/books/1.png',
                        locked: true,
                      ),
                      _BookCard(
                        title: 'Gagambang Bata',
                        image: 'assets/images/books/2.png',
                        locked: false,
                      ),
                      _BookCard(
                        title: 'Ako si Bingbong',
                        image: 'assets/images/books/3.png',
                        locked: true,
                      ),
                    ],
                  ),
                ),
              ),

              // ===== BOTTOM MENU =====
              Container(
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.orange[700],
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    _BottomMenuItem(icon: Icons.music_note, label: 'Music'),
                    _BottomMenuItem(icon: Icons.favorite, label: 'My Fave'),
                    _BottomMenuItem(
                      icon: Icons.videogame_asset,
                      label: 'Games',
                    ),
                    _BottomMenuItem(icon: Icons.settings, label: 'Settings'),
                  ],
                ),
              ),
            ],
          ),

          // ===== RIGHT SIDE MENU =====
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              width: 80,
              margin: const EdgeInsets.only(top: 100, bottom: 100),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.25),
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  _SideMenuItem(icon: Icons.settings, label: 'Settings'),
                  _SideMenuItem(icon: Icons.mail, label: 'Mail Box'),
                  _SideMenuItem(icon: Icons.edit_note, label: 'Write Us'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// === Helper Widgets ===
class _CategoryButton extends StatelessWidget {
  final String label;
  const _CategoryButton({required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _BookCard extends StatelessWidget {
  final String title;
  final String image;
  final bool locked;
  const _BookCard({
    required this.title,
    required this.image,
    this.locked = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 16, bottom: 12, top: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              image,
              height: double.infinity,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          if (locked)
            Center(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.black45,
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(12),
                child: const Icon(Icons.lock, color: Colors.white, size: 40),
              ),
            ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(16),
                ),
              ),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _BottomMenuItem({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.white),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white)),
      ],
    );
  }
}

class _SideMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _SideMenuItem({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        children: [
          Icon(icon, color: Colors.orange),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
