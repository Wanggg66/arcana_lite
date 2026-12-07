import 'package:flutter/material.dart';

import '../models/journal_entry.dart';
import '../models/tarot_card.dart';
import '../services/api_service.dart';
import '../widgets/tarot_card_widget.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  List<JournalEntry> entries = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadEntries();
  }

  Future<void> loadEntries() async {
    if (!mounted) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await ApiService.getEntries();

      if (!mounted) return;

      setState(() {
        entries = result;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = error.toString();
      });
    }
  }

  // CREATE AND UPDATE
  Future<void> showEntryForm({JournalEntry? entry}) async {
    final formKey = GlobalKey<FormState>();

    final titleController = TextEditingController(text: entry?.title ?? '');

    final reflectionController = TextEditingController(
      text: entry?.reflection ?? '',
    );

    String selectedCard = entry?.cardName ?? tarotCards.first.name;
    bool isSaving = false;

    try {
      await showDialog(
        context: context,
        builder: (dialogContext) {
          return StatefulBuilder(
            builder: (dialogContext, setDialogState) {
              return AlertDialog(
                backgroundColor: tarotCardBackground,
                title: Text(
                  entry == null ? 'New Journal Entry' : 'Edit Journal Entry',
                  style: const TextStyle(color: tarotGold),
                ),
                content: Form(
                  key: formKey,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextFormField(
                          controller: titleController,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            labelText: 'Entry Title',
                            labelStyle: TextStyle(color: tarotPurple),
                            prefixIcon: Icon(Icons.edit, color: tarotGold),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter a title';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        DropdownButtonFormField<String>(
                          initialValue: selectedCard,
                          dropdownColor: tarotCardBackground,
                          decoration: const InputDecoration(
                            labelText: 'Related Tarot Card',
                            labelStyle: TextStyle(color: tarotPurple),
                            prefixIcon: Icon(Icons.style, color: tarotGold),
                          ),
                          items: tarotCards.map((card) {
                            return DropdownMenuItem(
                              value: card.name,
                              child: Text(card.name),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setDialogState(() {
                                selectedCard = value;
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: reflectionController,
                          style: const TextStyle(color: Colors.white),
                          maxLines: 5,
                          decoration: const InputDecoration(
                            labelText: 'Your Reflection',
                            labelStyle: TextStyle(color: tarotPurple),
                            alignLabelWithHint: true,
                            prefixIcon: Icon(Icons.menu_book, color: tarotGold),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please write your reflection';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: isSaving
                        ? null
                        : () => Navigator.pop(dialogContext),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(color: Colors.white60),
                    ),
                  ),
                  FilledButton(
                    onPressed: isSaving
                        ? null
                        : () async {
                            if (!formKey.currentState!.validate()) {
                              return;
                            }

                            setDialogState(() {
                              isSaving = true;
                            });

                            final newEntry = JournalEntry(
                              id: entry?.id,
                              title: titleController.text.trim(),
                              cardName: selectedCard,
                              reflection: reflectionController.text.trim(),
                              date:
                                  entry?.date ??
                                  DateTime.now()
                                      .toIso8601String()
                                      .split('T')
                                      .first,
                            );

                            try {
                              if (entry == null) {
                                await ApiService.createEntry(newEntry);
                              } else {
                                await ApiService.updateEntry(newEntry);
                              }

                              if (!mounted || !dialogContext.mounted) {
                                return;
                              }

                              Navigator.pop(dialogContext);

                              await loadEntries();

                              if (!mounted) return;

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    entry == null
                                        ? 'Journal entry created!'
                                        : 'Journal entry updated!',
                                  ),
                                ),
                              );
                            } catch (error) {
                              if (!mounted || !dialogContext.mounted) {
                                return;
                              }

                              setDialogState(() {
                                isSaving = false;
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Error: $error')),
                              );
                            }
                          },
                    style: FilledButton.styleFrom(backgroundColor: tarotPurple),
                    child: isSaving
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(entry == null ? 'Save Entry' : 'Update'),
                  ),
                ],
              );
            },
          );
        },
      );
    } finally {

    }
  }

  // DELETE
  Future<void> deleteEntry(JournalEntry entry) async {
    if (entry.id == null) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: tarotCardBackground,
          title: const Text(
            'Delete Entry?',
            style: TextStyle(color: tarotGold),
          ),
          content: const Text(
            'Are you sure you want to delete this journal entry?',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.redAccent),
              ),
            ),
          ],
        );
      },
    );

    if (!mounted || confirm != true) return;

    try {
      await ApiService.deleteEntry(entry.id!);

      if (!mounted) return;

      await loadEntries();

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Journal entry deleted!')));
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $error')));
    }
  }

  // VIEW ENTRY
  void viewEntry(JournalEntry entry) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: tarotCardBackground,
          title: Text(entry.title, style: const TextStyle(color: tarotGold)),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Card: ${entry.cardName}',
                  style: const TextStyle(color: tarotPurple),
                ),
                const SizedBox(height: 8),
                Text(
                  'Date: ${entry.date}',
                  style: const TextStyle(color: Colors.white54),
                ),
                const SizedBox(height: 18),
                Text(
                  entry.reflection,
                  style: const TextStyle(color: Colors.white70, height: 1.6),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close', style: TextStyle(color: tarotGold)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tarotBackground,
      appBar: AppBar(
        backgroundColor: tarotBackground,
        centerTitle: true,
        title: const Text(
          'My Tarot Journal',
          style: TextStyle(color: tarotGold, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: loadEntries,
            icon: const Icon(Icons.refresh, color: tarotGold),
            tooltip: 'Refresh entries',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showEntryForm(),
        backgroundColor: tarotPurple,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('New Entry'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: tarotGold))
          : errorMessage != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.cloud_off, color: tarotGold, size: 50),
                    const SizedBox(height: 15),
                    const Text(
                      'Unable to load your journal',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white54),
                    ),
                    const SizedBox(height: 18),
                    FilledButton(
                      onPressed: loadEntries,
                      child: const Text('Try Again'),
                    ),
                  ],
                ),
              ),
            )
          : entries.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.menu_book, color: tarotGold, size: 65),
                    const SizedBox(height: 18),
                    const Text(
                      'Your journal is empty',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Start recording your thoughts and tarot readings.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white60),
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: () => showEntryForm(),
                      icon: const Icon(Icons.add),
                      label: const Text('Create First Entry'),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 100),
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final entry = entries[index];

                return Card(
                  color: tarotCardBackground,
                  margin: const EdgeInsets.only(bottom: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: tarotPurple.withValues(alpha: 0.3)),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(15),
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFF493064),
                      child: Icon(Icons.menu_book, color: tarotGold),
                    ),
                    title: Text(
                      entry.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        '${entry.cardName} • ${entry.date}',
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    onTap: () => viewEntry(entry),
                    trailing: PopupMenuButton<String>(
                      icon: const Icon(Icons.more_vert, color: tarotGold),
                      color: tarotCardBackground,
                      onSelected: (value) {
                        if (value == 'edit') {
                          showEntryForm(entry: entry);
                        } else if (value == 'delete') {
                          deleteEntry(entry);
                        }
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem(
                          value: 'edit',
                          child: Text(
                            'Edit',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        PopupMenuItem(
                          value: 'delete',
                          child: Text(
                            'Delete',
                            style: TextStyle(color: Colors.redAccent),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
