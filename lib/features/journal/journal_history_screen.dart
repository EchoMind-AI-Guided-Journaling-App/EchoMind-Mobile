import 'package:flutter/material.dart';

import 'compose_entry_screen.dart';
import 'widgets/journal_entry_card.dart';

class JournalHistoryScreen extends StatefulWidget {
  const JournalHistoryScreen({super.key});

  @override
  State<JournalHistoryScreen> createState() => _JournalHistoryScreenState();
}

class _JournalHistoryScreenState extends State<JournalHistoryScreen> {
  String _chip = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('My Journal'),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.calendar_month_outlined))],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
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
              children: ['All', 'Gratitude', 'Reflection', 'Growth']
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
          _section(context, 'Today', _sample(context)),
          _section(context, 'Yesterday', _sample(context, time: '9:15 PM')),
          _section(context, 'March 10', _sample(context, time: '7:40 AM')),
        ],
      ),
    );
  }

  Widget _section(BuildContext context, String title, List<Widget> cards) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Theme.of(context).colorScheme.primary)),
        const SizedBox(height: 10),
        ...cards,
        const SizedBox(height: 16),
      ],
    );
  }

  List<Widget> _sample(BuildContext context, {String time = '8:30 AM'}) {
    return [
      JournalEntryCard(
        time: time,
        mood: '😊 Happy',
        question: "What are three things you're grateful for today?",
        preview: 'I am grateful for my family, a quiet morning, and finishing my assignment...',
        tags: const ['Gratitude', 'Morning'],
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => const ComposeEntryScreen(
              appBarTitle: "Today's Questions",
              category: 'GRATITUDE',
              prompt: "What are three things you're grateful for today?",
            ),
          ),
        ),
      ),
    ];
  }
}
