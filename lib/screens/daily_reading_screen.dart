import 'dart:math';

import 'package:flutter/material.dart';

import '../models/tarot_card.dart';
import '../widgets/tarot_card_widget.dart';

class DailyReadingScreen extends StatefulWidget {
  const DailyReadingScreen({super.key});

  @override
  State<DailyReadingScreen> createState() => _DailyReadingScreenState();
}

class _DailyReadingScreenState extends State<DailyReadingScreen> {
  TarotCard? dailyCard;
  List<TarotCard> spreadCards = [];

  final Random random = Random();

  void drawDailyCard() {
    setState(() {
      dailyCard = tarotCards[random.nextInt(tarotCards.length)];
    });
  }

  void drawThreeCardSpread() {
    final cards = List<TarotCard>.from(tarotCards);
    cards.shuffle(random);

    setState(() {
      spreadCards = cards.take(3).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tarotBackground,
      appBar: AppBar(
        backgroundColor: tarotBackground,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Daily Reading',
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
              'Listen to Your Intuition',
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Take a moment, focus on your thoughts, and discover what your cards reveal.',
              style: TextStyle(color: Colors.white60, height: 1.6),
            ),

            const SizedBox(height: 30),

            // DAILY CARD SECTION
            _buildSectionTitle('Your Daily Card', Icons.wb_twilight),
            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: tarotCardBackground,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: tarotPurple.withValues(alpha: 0.4)),
              ),
              child: Column(
                children: [
                  if (dailyCard == null) ...[
                    const Icon(Icons.auto_awesome, color: tarotGold, size: 65),
                    const SizedBox(height: 15),
                    const Text(
                      'Your card is waiting',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Draw a card to reveal your daily message.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white60),
                    ),
                  ] else ...[
                    TarotCardWidget(card: dailyCard!),
                    const SizedBox(height: 15),
                    const Text(
                      'Your Daily Message',
                      style: TextStyle(
                        color: tarotGold,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      dailyCard!.description,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white70,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                _ReadingCardDetail(card: dailyCard!),
                          ),
                        );
                      },
                      child: const Text(
                        'Explore Card Details',
                        style: TextStyle(color: tarotGold),
                      ),
                    ),
                  ],

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: drawDailyCard,
                      icon: const Icon(Icons.auto_awesome),
                      label: Text(
                        dailyCard == null
                            ? 'Draw My Daily Card'
                            : 'Draw Another Card',
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: tarotPurple,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            // THREE CARD SPREAD SECTION
            _buildSectionTitle('Three-Card Spread', Icons.style),
            const SizedBox(height: 8),
            const Text(
              'Explore your journey through the past, present, and future.',
              style: TextStyle(color: Colors.white60, height: 1.5),
            ),

            const SizedBox(height: 18),

            if (spreadCards.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: tarotCardBackground,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: tarotPurple.withValues(alpha: 0.3)),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.auto_awesome, color: tarotGold, size: 45),
                    SizedBox(height: 12),
                    Text(
                      'Three cards await your discovery',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              )
            else
              Column(
                children: [
                  _buildSpreadCard(
                    'PAST',
                    'What has shaped your journey',
                    spreadCards[0],
                  ),
                  const SizedBox(height: 15),
                  _buildSpreadCard(
                    'PRESENT',
                    'Where you are right now',
                    spreadCards[1],
                  ),
                  const SizedBox(height: 15),
                  _buildSpreadCard(
                    'FUTURE',
                    'What may lie ahead',
                    spreadCards[2],
                  ),
                ],
              ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: drawThreeCardSpread,
                icon: const Icon(Icons.refresh),
                label: Text(
                  spreadCards.isEmpty
                      ? 'Reveal Three Cards'
                      : 'Generate New Spread',
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: tarotGold,
                  side: const BorderSide(color: tarotGold),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Center(
              child: Text(
                '✦  Trust your intuition  ✦',
                style: TextStyle(
                  color: tarotGold,
                  fontStyle: FontStyle.italic,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: tarotGold, size: 21),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            color: tarotGold,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildSpreadCard(String position, String subtitle, TarotCard card) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: tarotCardBackground,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tarotPurple.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Container(
            height: 75,
            width: 65,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF493064), Color(0xFF211632)],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: tarotGold),
            ),
            child: Icon(card.symbol, color: tarotGold, size: 30),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  position,
                  style: const TextStyle(
                    color: tarotGold,
                    fontSize: 11,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  card.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  card.meaning,
                  style: const TextStyle(color: tarotPurple, fontSize: 12),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white54, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// SIMPLE DETAIL VIEW FOR A DRAWN CARD
class _ReadingCardDetail extends StatelessWidget {
  final TarotCard card;

  const _ReadingCardDetail({required this.card});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tarotBackground,
      appBar: AppBar(
        backgroundColor: tarotBackground,
        title: const Text('Your Card'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TarotCardWidget(card: card),
              const SizedBox(height: 25),
              Text(
                card.description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white70,
                  height: 1.7,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
