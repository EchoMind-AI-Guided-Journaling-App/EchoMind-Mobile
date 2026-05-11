import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/echo_logo.dart';
import '../journal/free_thoughts_screen.dart';
import '../journal/mood_tracker_screen.dart';
import '../journal/todays_questions_screen.dart';
import '../profile/settings_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final peach = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const EchoLogo(size: 44),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
                    ),
                    icon: const Icon(Icons.settings_outlined),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text('Ready to reflect on your day?', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 20),
              _StreakCard(color: peach),
              const SizedBox(height: 14),
              const _WeeklyGoalCard(),
              const SizedBox(height: 24),
              Row(
                children: [
                  Text("Today's Questions", style: Theme.of(context).textTheme.titleMedium),
                  const Spacer(),
                  TextButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => const TodaysQuestionsScreen()),
                    ),
                    child: const Text('View All'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _QuestionPreview(
                tag: 'MORNING',
                minutes: '2 min',
                question: "What are three things you're grateful for today?",
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const TodaysQuestionsScreen()),
                ),
              ),
              const SizedBox(height: 12),
              _QuestionPreview(
                tag: 'EVENING',
                minutes: '3 min',
                question: 'What made you smile today?',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const TodaysQuestionsScreen()),
                ),
              ),
              const SizedBox(height: 20),
              _AffirmationCard(isDark: isDark),
              const SizedBox(height: 20),
              _ActionRow(
                label: 'Free Thoughts',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const FreeThoughtsScreen()),
                ),
              ),
              const SizedBox(height: 10),
              _ActionRow(
                label: 'Mood Entry',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const MoodTrackerScreen()),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _StreakCard extends StatelessWidget {
  const _StreakCard({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(Icons.local_fire_department_rounded, color: Theme.of(context).colorScheme.onSurface, size: 36),
          const SizedBox(width: 12),
          Text(
            '7 DAY STREAK',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 22),
          ),
        ],
      ),
    );
  }
}

class _WeeklyGoalCard extends StatelessWidget {
  const _WeeklyGoalCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Weekly Goal', style: Theme.of(context).textTheme.titleMedium),
                Text('13/20 entries', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(value: 13 / 20, minHeight: 10),
            ),
            const SizedBox(height: 10),
            Text(
              "You're doing great! Keep it up 💪",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _QuestionPreview extends StatelessWidget {
  const _QuestionPreview({
    required this.tag,
    required this.minutes,
    required this.question,
    required this.onTap,
  });

  final String tag;
  final String minutes;
  final String question;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(tag, style: Theme.of(context).textTheme.labelSmall),
                  ),
                  const SizedBox(width: 8),
                  Text(minutes, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
              const SizedBox(height: 10),
              Text(question, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 16)),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text('Tap to answer', style: Theme.of(context).textTheme.labelLarge),
                  const Spacer(),
                  Icon(Icons.edit_outlined, size: 20, color: Theme.of(context).colorScheme.primary),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AffirmationCard extends StatelessWidget {
  const _AffirmationCard({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final green = isDark ? AppColors.darkGreenAccent : AppColors.lightGreenAccent;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: green.withValues(alpha: isDark ? 0.5 : 0.55),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        'Your thoughts create your reality ✨',
        style: Theme.of(context).textTheme.titleMedium,
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(label, style: Theme.of(context).textTheme.titleMedium),
        trailing: Icon(Icons.add_circle_outline, color: Theme.of(context).colorScheme.primary),
        onTap: onTap,
      ),
    );
  }
}
