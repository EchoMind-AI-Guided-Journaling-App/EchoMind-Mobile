import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/primary_button.dart';

class ComposeEntryScreen extends StatefulWidget {
  const ComposeEntryScreen({
    super.key,
    required this.appBarTitle,
    required this.category,
    required this.prompt,
    this.initialBody,
  });

  final String appBarTitle;
  final String category;
  final String prompt;

  /// Prefill when editing an existing answer (e.g. from [ViewAnswerScreen]).
  final String? initialBody;

  @override
  State<ComposeEntryScreen> createState() => _ComposeEntryScreenState();
}

class _ComposeEntryScreenState extends State<ComposeEntryScreen> {
  final _controller = TextEditingController();
  int _chars = 0;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialBody;
    if (initial != null && initial.isNotEmpty) {
      _controller.text = initial;
    }
    _controller.addListener(() {
      final t = _controller.text;
      final words = t.trim().isEmpty ? 0 : t.trim().split(RegExp(r'\s+')).length;
      setState(() {
        _chars = t.length;
        _wordCount = words;
      });
    });
  }

  int _wordCount = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final banner = isDark ? AppColors.darkGreenAccent : AppColors.lightGreenAccent;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.of(context).pop()),
        title: Text(widget.appBarTitle),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.open_in_full_rounded))],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: banner.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                '> ${widget.category} — ${widget.prompt}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 15),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: TextField(
                controller: _controller,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: InputDecoration(
                  alignLabelWithHint: true,
                  hintText:
                      "Start writing here... Your thoughts are safe with us. There's no right or wrong way to express yourself.",
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('$_chars characters', style: Theme.of(context).textTheme.bodySmall),
                Text('$_wordCount words', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.format_bold)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.format_italic)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.format_list_bulleted)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Text(
              'This is your safe space. Write without judgment ✨',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: PrimaryButton(
              label: 'Save Entry',
              icon: Icons.send_rounded,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}
