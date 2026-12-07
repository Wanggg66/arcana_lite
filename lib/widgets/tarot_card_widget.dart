import 'package:flutter/material.dart';

import '../models/tarot_card.dart';

const Color tarotBackground = Color(0xFF100B1D);
const Color tarotCardBackground = Color(0xFF211632);
const Color tarotPurple = Color(0xFF9B70D6);
const Color tarotGold = Color(0xFFE4C27A);

class TarotCardWidget extends StatelessWidget {
  final TarotCard card;
  final VoidCallback? onTap;
  final bool compact;

  const TarotCardWidget({
    super.key,
    required this.card,
    this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: compact ? 145 : double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: tarotCardBackground,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: tarotPurple.withValues(alpha: 0.45)),
          boxShadow: [
            BoxShadow(
              color: tarotPurple.withValues(alpha: 0.08),
              blurRadius: 12,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              card.number,
              style: const TextStyle(
                color: tarotGold,
                fontSize: 16,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              height: compact ? 90 : 120,
              width: compact ? 90 : 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: tarotPurple.withValues(alpha: 0.13),
                border: Border.all(color: tarotGold.withValues(alpha: 0.5)),
              ),
              child: Icon(
                card.symbol,
                color: tarotGold,
                size: compact ? 42 : 55,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              card.name,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: compact ? 14 : 17,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              card.meaning,
              textAlign: TextAlign.center,
              style: const TextStyle(color: tarotPurple, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
