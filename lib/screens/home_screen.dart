import 'package:flutter/material.dart';

import '../widgets/tarot_card_widget.dart';

class HomeScreen extends StatelessWidget {
  final Function(int) onNavigate;

  const HomeScreen({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tarotBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 18),

              // HEADER
              Row(
                children: [
                  const Icon(Icons.nights_stay, color: tarotGold, size: 27),
                  const SizedBox(width: 10),
                  const Text(
                    'ARCANA LITE',
                    style: TextStyle(
                      color: tarotGold,
                      fontSize: 17,
                      letterSpacing: 3,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  const Icon(Icons.auto_awesome, color: Colors.white70),
                ],
              ),

              const SizedBox(height: 38),

              // INTRODUCTION
              const Text(
                'Discover what the universe\nhas to tell you.',
                style: TextStyle(
                  fontSize: 27,
                  height: 1.4,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'A little reflection, one card at a time.',
                style: TextStyle(color: Colors.white60, fontSize: 14),
              ),

              const SizedBox(height: 30),

              // DAILY READING CARD
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF493064), Color(0xFF241833)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(color: tarotPurple.withValues(alpha: 0.5)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "TODAY'S REFLECTION",
                      style: TextStyle(
                        color: tarotGold,
                        letterSpacing: 2,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Center(
                      child: Icon(
                        Icons.auto_awesome,
                        size: 80,
                        color: tarotGold,
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Center(
                      child: Text(
                        'Your daily card awaits',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Center(
                      child: Text(
                        'Take a moment to reflect on your day.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () => onNavigate(2),
                        icon: const Icon(Icons.auto_awesome),
                        label: const Text('Draw a Tarot Card'),
                        style: FilledButton.styleFrom(
                          backgroundColor: tarotPurple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // EXPLORE SECTION
              const Text(
                'Explore Your Journey',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _FeatureCard(
                      icon: Icons.style,
                      title: 'Tarot Library',
                      subtitle: 'Explore six cards',
                      onTap: () => onNavigate(1),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _FeatureCard(
                      icon: Icons.menu_book,
                      title: 'My Journal',
                      subtitle: 'Save your readings',
                      onTap: () => onNavigate(3),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // THREE CARD READING
              InkWell(
                onTap: () => onNavigate(2),
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: tarotCardBackground,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: tarotPurple.withValues(alpha: 0.3),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.auto_awesome, color: tarotGold, size: 35),
                      SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Three-Card Spread',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Discover your past, present and future.',
                              style: TextStyle(
                                color: Colors.white60,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios, color: tarotGold, size: 16),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Center(
                child: Text(
                  '✦  Trust your intuition  ✦',
                  style: TextStyle(
                    color: tarotGold,
                    letterSpacing: 1.5,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: tarotCardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: tarotPurple.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: tarotGold, size: 28),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(color: Colors.white54, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
