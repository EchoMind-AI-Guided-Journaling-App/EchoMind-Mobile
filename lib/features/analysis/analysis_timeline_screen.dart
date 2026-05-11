import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class AnalysisTimelineScreen extends StatefulWidget {
  const AnalysisTimelineScreen({super.key});

  @override
  State<AnalysisTimelineScreen> createState() => _AnalysisTimelineScreenState();
}

class _AnalysisTimelineScreenState extends State<AnalysisTimelineScreen> {
  int _range = 0; // 0 week, 1 month, 2 all

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.of(context).pop()),
        title: const Text('Analysis'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              _FilterChip(label: 'This Week', selected: _range == 0, onTap: () => setState(() => _range = 0)),
              const SizedBox(width: 8),
              _FilterChip(label: 'This Month', selected: _range == 1, onTap: () => setState(() => _range = 1)),
              const SizedBox(width: 8),
              _FilterChip(label: 'All Time', selected: _range == 2, onTap: () => setState(() => _range = 2)),
            ],
          ),
          const SizedBox(height: 20),
          _DayCard(
            title: 'Today, March 12',
            badge: 'CURRENT',
            entries: '4',
            time: '45m',
            mood: '8.2',
            insight: 'Your entries show high gratitude today — keep nurturing that perspective.',
          ),
          const SizedBox(height: 14),
          _DayCard(
            title: 'Yesterday, March 11',
            badge: '',
            entries: '2',
            time: '22m',
            mood: '6.5',
            insight: 'Mood dipped slightly in the evening — consider a short wind-down routine.',
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
    );
  }
}

class _DayCard extends StatelessWidget {
  const _DayCard({
    required this.title,
    required this.badge,
    required this.entries,
    required this.time,
    required this.mood,
    required this.insight,
  });

  final String title;
  final String badge;
  final String entries;
  final String time;
  final String mood;
  final String insight;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(title, style: Theme.of(context).textTheme.titleMedium)),
                if (badge.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.lightPrimary.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(badge, style: Theme.of(context).textTheme.labelSmall),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _mini(context, 'Entries', entries),
                _mini(context, 'Time', time),
                _mini(context, 'Avg Mood', mood),
              ],
            ),
            const SizedBox(height: 12),
            Text('Emotional Tone', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 8),
            _toneBar(context, '😊', 0.7),
            _toneBar(context, '😐', 0.2),
            _toneBar(context, '😔', 0.1),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.lightGreenAccent.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lightbulb_outline, size: 20),
                  const SizedBox(width: 8),
                  Expanded(child: Text(insight, style: Theme.of(context).textTheme.bodyMedium)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(onPressed: () {}, child: const Text('More Details')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mini(BuildContext context, String a, String b) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(a, style: Theme.of(context).textTheme.bodySmall),
          Text(b, style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }

  Widget _toneBar(BuildContext context, String emoji, double v) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Text(emoji),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(value: v, minHeight: 8),
            ),
          ),
        ],
      ),
    );
  }
}
