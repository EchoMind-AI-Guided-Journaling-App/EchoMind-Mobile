import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../journal/view_all_entries_screen.dart';
import 'analysis_timeline_screen.dart';

class AnalysisDayScreen extends StatelessWidget {
  const AnalysisDayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Analysis'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const AnalysisTimelineScreen()),
            ),
            child: const Text('Timeline'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Mood Throughout Day', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text('Overall: Positive & Energetic', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 16),
          _BarChartPlaceholder(isDark: Theme.of(context).brightness == Brightness.dark),
          const SizedBox(height: 24),
          Text('Key Highlights', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(child: _StatMini(title: 'Journal Entries', value: '3')),
              SizedBox(width: 10),
              Expanded(child: _StatMini(title: 'Focus Time', value: '2h 15m')),
              SizedBox(width: 10),
              Expanded(child: _StatMini(title: 'Reflections', value: '5')),
            ],
          ),
          const SizedBox(height: 24),
          Text('Improvement Suggestions', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          const _SuggestionCard(title: 'Evening Wind-Down', body: 'Try 10 minutes of breathing before sleep.'),
          const SizedBox(height: 10),
          const _SuggestionCard(title: 'Stay Hydrated', body: 'Aim for steady water intake through the afternoon.'),
          const SizedBox(height: 24),
          Text("Today's Progress", style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          _ProgressRow(label: 'Overall Score', value: 0.78),
          _ProgressRow(label: 'Mood Quality', value: 0.72),
          _ProgressRow(label: 'Consistency', value: 0.65),
          _ProgressRow(label: 'Engagement', value: 0.81),
          const SizedBox(height: 20),
          OutlinedButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ViewAllEntriesScreen()),
            ),
            child: const Text('View All Entries'),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.lightGreenAccent.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              'Small steps add up — keep showing up for yourself ✨',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _BarChartPlaceholder extends StatelessWidget {
  const _BarChartPlaceholder({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final labels = ['Morning', 'Noon', 'Afternoon', 'Evening'];
    final heights = [0.75, 0.55, 0.85, 0.45];
    return SizedBox(
      height: 160,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(4, (i) {
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        width: double.infinity,
                        height: 120 * heights[i],
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkPrimary.withValues(alpha: 0.55) : AppColors.lightPrimary.withValues(alpha: 0.65),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(labels[i], style: Theme.of(context).textTheme.bodySmall),
                  Text(i < 2 ? 'High' : 'Low', style: Theme.of(context).textTheme.labelSmall),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _StatMini extends StatelessWidget {
  const _StatMini({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 6),
            Text(value, style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}

class _SuggestionCard extends StatelessWidget {
  const _SuggestionCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 16)),
            const SizedBox(height: 6),
            Text(body, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

class _ProgressRow extends StatelessWidget {
  const _ProgressRow({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: Theme.of(context).textTheme.bodyMedium),
              Text('${(value * 100).round()}%', style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(value: value, minHeight: 8),
          ),
        ],
      ),
    );
  }
}
