import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import 'compose_entry_screen.dart';
import 'view_answer_screen.dart';

class TodaysQuestionsScreen extends StatelessWidget {
  const TodaysQuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final items = [
      _Q(
        min: '2 min',
        cat: 'GRATITUDE',
        color: AppColors.lightGreenAccent,
        status: 'Pending',
        done: false,
        text: "What are three things you're grateful for today?",
      ),
      _Q(
        min: '4 min',
        cat: 'REFLECTION',
        color: AppColors.lightTealTag,
        status: 'Pending',
        done: false,
        text: 'What challenged you today and what did you learn?',
      ),
      _Q(
        min: '3 min',
        cat: 'GROWTH',
        color: const Color(0xFFE8D4A8),
        status: 'Completed',
        done: true,
        text: 'Name one habit you want to strengthen this week.',
        savedAnswer:
            'I want to strengthen my morning journaling — even five minutes counts. '
            'I also want to sleep before midnight on weeknights so I am less rushed in the morning.',
      ),
      _Q(
        min: '2 min',
        cat: 'MINDFULNESS',
        color: AppColors.lightTealTag,
        status: 'Pending',
        done: false,
        text: 'Where did you feel most present today?',
      ),
      _Q(
        min: '3 min',
        cat: 'EVENING',
        color: AppColors.lightPrimary.withValues(alpha: 0.5),
        status: 'Pending',
        done: false,
        text: 'What would you tell a friend about your day?',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text("Today's Questions"),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.tune_rounded)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Text('Tuesday, March 12', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 6),
          Text('5 questions ready for you today.', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 20),
          ...items.map((q) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _QuestionCard(
                  q: q,
                  isDark: isDark,
                  onOpen: () {
                    if (q.done) {
                      final answer = q.savedAnswer ??
                          '(No saved text yet — connect the API to load real answers.)';
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ViewAnswerScreen(
                            category: q.cat,
                            prompt: q.text,
                            answerBody: answer,
                            savedLabel: 'Saved · March 12 · 9:18 AM',
                          ),
                        ),
                      );
                      return;
                    }
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ComposeEntryScreen(
                          appBarTitle: "Today's Questions",
                          category: q.cat,
                          prompt: q.text,
                        ),
                      ),
                    );
                  },
                ),
              )),
        ],
      ),
    );
  }
}

class _Q {
  const _Q({
    required this.min,
    required this.cat,
    required this.color,
    required this.status,
    required this.done,
    required this.text,
    this.savedAnswer,
  });

  final String min;
  final String cat;
  final Color color;
  final String status;
  final bool done;
  final String text;

  /// Mock saved body for completed prompts; replace with API data later.
  final String? savedAnswer;
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({required this.q, required this.isDark, required this.onOpen});

  final _Q q;
  final bool isDark;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final border = Theme.of(context).colorScheme.primary.withValues(alpha: 0.45);
    return Material(
      color: q.done
          ? Theme.of(context).cardColor
          : Theme.of(context).colorScheme.primary.withValues(alpha: isDark ? 0.12 : 0.18),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onOpen,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: border, width: q.done ? 1 : 1.2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(q.min, style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: q.color.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(8)),
                    child: Text(q.cat, style: Theme.of(context).textTheme.labelSmall),
                  ),
                  const Spacer(),
                  Text(
                    '● ${q.status}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: q.done ? Colors.green.shade600 : Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(q.text, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 16)),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text(
                    q.done ? 'View your answer' : 'Tap to start writing',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const Spacer(),
                  Icon(q.done ? Icons.chevron_right : Icons.edit_outlined, size: 22),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
