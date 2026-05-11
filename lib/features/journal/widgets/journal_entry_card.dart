import 'package:flutter/material.dart';

import '../compose_entry_screen.dart';

/// Journal list row — used by My Journal and View All Entries (Analysis).
class JournalEntryCard extends StatelessWidget {
  const JournalEntryCard({
    super.key,
    required this.time,
    required this.mood,
    required this.question,
    required this.preview,
    required this.tags,
    this.onTap,
  });

  final String time;
  final String mood;
  final String question;
  final String preview;
  final List<String> tags;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap ??
            () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ComposeEntryScreen(
                      appBarTitle: "Today's Questions",
                      category: tags.isNotEmpty ? tags.first.toUpperCase() : 'ENTRY',
                      prompt: question,
                    ),
                  ),
                ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(time, style: Theme.of(context).textTheme.bodySmall),
                  const Spacer(),
                  Text(mood, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
              const SizedBox(height: 8),
              Text(question, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 16)),
              const SizedBox(height: 8),
              Text(
                preview,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: tags
                    .map(
                      (t) => Chip(
                        label: Text(t, style: const TextStyle(fontSize: 11)),
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                        backgroundColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
                      ),
                    )
                    .toList(),
              ),
              const Align(alignment: Alignment.centerRight, child: Icon(Icons.chevron_right)),
            ],
          ),
        ),
      ),
    );
  }
}
