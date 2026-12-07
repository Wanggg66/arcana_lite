import 'package:flutter/material.dart';

class TarotCard {
  final String name;
  final String number;
  final String meaning;
  final String description;
  final IconData symbol;

  const TarotCard({
    required this.name,
    required this.number,
    required this.meaning,
    required this.description,
    required this.symbol,
  });
}

const List<TarotCard> tarotCards = [
  TarotCard(
    name: 'The Fool',
    number: '0',
    meaning: 'New Beginnings',
    description: 'Represents new journeys, innocence, freedom, and unlimited possibilities. Take a leap of faith and embrace the unknown.',
    symbol: Icons.explore,
  ),
  TarotCard(
    name: 'The Magician',
    number: 'I',
    meaning: 'Manifestation',
    description: 'Represents creativity, confidence, and the ability to turn ideas into reality.',
    symbol: Icons.auto_awesome,
  ),
  TarotCard(
    name: 'The High Priestess',
    number: 'II',
    meaning: 'Intuition',
    description: 'Represents wisdom, mystery, and inner knowledge. Trust your intuition.',
    symbol: Icons.nightlight_round,
  ),
  TarotCard(
    name: 'The Empress',
    number: 'III',
    meaning: 'Abundance',
    description: 'Symbolizes growth, beauty, nurturing, and abundance.',
    symbol: Icons.local_florist,
  ),
  TarotCard(
    name: 'The Emperor',
    number: 'IV',
    meaning: 'Authority',
    description: 'Represents structure, leadership, stability, and discipline.',
    symbol: Icons.shield,
  ),
  TarotCard(
    name: 'The Lovers',
    number: 'VI',
    meaning: 'Connection',
    description: 'Represents relationships, harmony, and meaningful choices.',
    symbol: Icons.favorite,
  ),
];
