import 'package:flutter/material.dart';

import 'widgets/journal_entry_card.dart';

/// Full list of entries opened from Analysis → "View All Entries".
class ViewAllEntriesScreen extends StatefulWidget {
  const ViewAllEntriesScreen({super.key});

  @override
  State<ViewAllEntriesScreen> createState() => _ViewAllEntriesScreenState();
}

class _ViewAllEntriesScreenState extends State<ViewAllEntriesScreen> {
  String _chip = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('All Entries'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.calendar_month_outlined)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Text(
            'Entries linked to this period',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search your entries...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['All', 'Gratitude', 'Reflection', 'Growth', 'Mood']
                  .map(
                    (c) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(c),
                        selected: _chip == c,
                        onSelected: (_) => setState(() => _chip = c),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 20),
          _section(context, 'Today', _samplesToday(context)),
          _section(context, 'Yesterday', _samplesYesterday(context)),
          _section(context, 'March 10', _samplesOlder(context)),
        ],
      ),
    );
  }

  Widget _section(BuildContext context, String title, List<Widget> cards) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
        const SizedBox(height: 10),
        ...cards,
        const SizedBox(height: 16),
      ],
    );
  }

  List<Widget> _samplesToday(BuildContext context) {
    return [
      JournalEntryCard(
        time: '8:30 AM',
        mood: '😊 Happy',
        question: "What are three things you're grateful for today?",
        preview: 'I am grateful for my family, a quiet morning, and finishing my assignment...',
        tags: const ['Gratitude', 'Morning'],
      ),
      JournalEntryCard(
        time: '1:15 PM',
        mood: '✨ Inspired',
        question: 'What challenged you today and what did you learn?',
        preview: 'Presentations are still hard, but I prepared better this time...',
        tags: const ['Reflection', 'Afternoon'],
      ),
    ];
  }

  List<Widget> _samplesYesterday(BuildContext context) {
    return [
      JournalEntryCard(
        time: '9:15 PM',
        mood: '💪 Motivated',
        question: 'What made you smile today?',
        preview: 'A message from an old friend and finishing my walk goal.',
        tags: const ['Evening', 'Growth'],
      ),
    ];
  }

  List<Widget> _samplesOlder(BuildContext context) {
    return [
      JournalEntryCard(
        time: '7:40 AM',
        mood: '😌 Calm',
        question: 'Where did you feel most present today?',
        preview: 'During morning coffee before the day got noisy.',
        tags: const ['Mindfulness', 'Morning'],
      ),
    ];
  }
}
