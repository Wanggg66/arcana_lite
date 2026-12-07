import 'package:flutter/material.dart';

import '../models/tarot_card.dart';
import '../widgets/tarot_card_widget.dart';

class TarotDetailScreen extends StatelessWidget {
  final TarotCard card;

  const TarotDetailScreen({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tarotBackground,
      appBar: AppBar(
        backgroundColor: tarotBackground,
        foregroundColor: tarotGold,
        elevation: 0,
        title: const Text(
          'Card Details',
          style: TextStyle(color: tarotGold, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 15),

            // TAROT CARD
            Container(
              width: 230,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF493064), Color(0xFF211632)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: tarotGold, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: tarotPurple.withValues(alpha: 0.25),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    card.number,
                    style: const TextStyle(
                      color: tarotGold,
                      fontSize: 20,
                      letterSpacing: 3,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Icon(card.symbol, color: tarotGold, size: 90),
                  const SizedBox(height: 25),
                  Text(
                    card.name.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: tarotGold,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '✦  ARCANA LITE  ✦',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 10,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // CARD NAME
            Text(
              card.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: tarotGold,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // CARD MEANING
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 9),
              decoration: BoxDecoration(
                color: tarotPurple.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: tarotPurple.withValues(alpha: 0.4)),
              ),
              child: Text(
                card.meaning,
                style: const TextStyle(
                  color: tarotPurple,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // DESCRIPTION
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: tarotCardBackground,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: tarotPurple.withValues(alpha: 0.25)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.auto_awesome, color: tarotGold, size: 20),
                      SizedBox(width: 10),
                      Text(
                        'Card Interpretation',
                        style: TextStyle(
                          color: tarotGold,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    card.description,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.8,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // BACK BUTTON
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back to Tarot Library'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: tarotGold,
                  side: const BorderSide(color: tarotGold),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
