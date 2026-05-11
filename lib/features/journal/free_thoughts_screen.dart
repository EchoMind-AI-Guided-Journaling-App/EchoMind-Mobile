import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/primary_button.dart';

class FreeThoughtsScreen extends StatefulWidget {
  const FreeThoughtsScreen({super.key});

  @override
  State<FreeThoughtsScreen> createState() => _FreeThoughtsScreenState();
}

class _FreeThoughtsScreenState extends State<FreeThoughtsScreen> {
  final _controller = TextEditingController();
  int _chars = 0;
  int _words = 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final t = _controller.text;
      setState(() {
        _chars = t.length;
        _words = t.trim().isEmpty ? 0 : t.trim().split(RegExp(r'\s+')).length;
      });
    });
  }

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
        title: const Text('Free Thoughts'),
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
                "WRITE FREELY — What's on your mind right now? Let your thoughts flow freely...",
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
                decoration: const InputDecoration(
                  hintText:
                      "Start writing here... Your thoughts are safe with us. There's no right or wrong way to express yourself. 🤍",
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
                Text('$_words words', style: Theme.of(context).textTheme.bodySmall),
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
