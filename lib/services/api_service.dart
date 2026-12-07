import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/journal_entry.dart';

class ApiService {
  // Android Emulator connects to your computer through 10.0.2.2.
  static const String baseUrl = 'https://arcana-lite-backend.vercel.app/api/journal';

  static const Duration timeoutDuration = Duration(seconds: 15);

  // GET: Retrieve all journal entries.
  static Future<List<JournalEntry>> getEntries() async {
    final response = await http
        .get(Uri.parse(baseUrl))
        .timeout(timeoutDuration);

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      final List<dynamic> entries = decoded is List ? decoded : decoded['data'];

      return entries.map((entry) => JournalEntry.fromJson(entry)).toList();
    }

    throw Exception('Failed to load journal entries: ${response.statusCode}');
  }

  // POST: Create a new journal entry.
  static Future<JournalEntry> createEntry(JournalEntry entry) async {
    final response = await http
        .post(
          Uri.parse(baseUrl),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(entry.toJson()),
        )
        .timeout(timeoutDuration);

    if (response.statusCode == 200 || response.statusCode == 201) {
      final decoded = jsonDecode(response.body);
      final data = decoded is Map && decoded.containsKey('data')
          ? decoded['data']
          : decoded;

      return JournalEntry.fromJson(data);
    }

    throw Exception('Failed to create journal entry: ${response.statusCode}');
  }

  // PUT: Update an existing journal entry.
  static Future<JournalEntry> updateEntry(JournalEntry entry) async {
    if (entry.id == null) {
      throw Exception('Cannot update an entry without an ID.');
    }

    final response = await http
        .put(
          Uri.parse('$baseUrl/${entry.id}'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(entry.toJson()),
        )
        .timeout(timeoutDuration);

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final data = decoded is Map && decoded.containsKey('data')
          ? decoded['data']
          : decoded;

      return JournalEntry.fromJson(data);
    }

    throw Exception('Failed to update journal entry: ${response.statusCode}');
  }

  // DELETE: Delete a journal entry.
  static Future<void> deleteEntry(int id) async {
    final response = await http
        .delete(Uri.parse('$baseUrl/$id'))
        .timeout(timeoutDuration);

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to delete journal entry: ${response.statusCode}');
    }
  }
}
