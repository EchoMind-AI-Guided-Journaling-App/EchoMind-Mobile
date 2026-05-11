import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import 'compose_entry_screen.dart';

/// Read-only screen for a saved journal answer ("View your answer" in Today's Questions).
/// Later: load `answerBody` from your backend by entry id.
class ViewAnswerScreen extends StatelessWidget {
  const ViewAnswerScreen({
    super.key,
    required this.category,
    required this.prompt,
    required this.answerBody,
    this.savedLabel,
  });

  final String category;
  final String prompt;
  final String answerBody;

  /// e.g. "Saved today · 8:42 AM" — optional mock for UI.
  final String? savedLabel;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final banner = isDark ? AppColors.darkGreenAccent : AppColors.lightGreenAccent;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text("Today's Questions"),
        actions: [
          IconButton(
            tooltip: 'Edit answer',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ComposeEntryScreen(
                    appBarTitle: "Today's Questions",
                    category: category,
                    prompt: prompt,
                    initialBody: answerBody,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: banner.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              '> $category — $prompt',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 15),
            ),
          ),
          if (savedLabel != null) ...[
            const SizedBox(height: 12),
            Text(
              savedLabel!,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          const SizedBox(height: 20),
          Text('Your answer', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Theme.of(context).dividerColor.withValues(alpha: 0.5)),
            ),
            child: SelectableText(
              answerBody,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.45),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'This entry is saved on this device only until the backend is connected.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
