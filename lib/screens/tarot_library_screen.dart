import 'package:flutter/material.dart';

import '../models/tarot_card.dart';
import '../widgets/tarot_card_widget.dart';
import 'tarot_detail_screen.dart';

class TarotLibraryScreen extends StatelessWidget {
  const TarotLibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tarotBackground,
      appBar: AppBar(
        backgroundColor: tarotBackground,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Tarot Library',
          style: TextStyle(
            color: tarotGold,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Discover the Cards',
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Explore the meanings and symbolism of six selected tarot cards.',
              style: TextStyle(
                color: Colors.white60,
                fontSize: 14,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 25),

            // CARD COUNT
            Row(
              children: [
                const Icon(Icons.auto_awesome, color: tarotGold, size: 18),
                const SizedBox(width: 8),
                Text(
                  '${tarotCards.length} Cards Available',
                  style: const TextStyle(
                    color: tarotGold,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // TAROT CARD GRID
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: tarotCards.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.78,
              ),
              itemBuilder: (context, index) {
                final card = tarotCards[index];

                return TarotCardWidget(
                  card: card,
                  compact: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TarotDetailScreen(card: card),
                      ),
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 25),

            const Center(
              child: Text(
                '✦  Every card tells a story  ✦',
                style: TextStyle(
                  color: tarotGold,
                  fontStyle: FontStyle.italic,
                  letterSpacing: 1.2,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
