import 'package:flutter/material.dart';

import '../../core/widgets/primary_button.dart';

class MoodTrackerScreen extends StatefulWidget {
  const MoodTrackerScreen({super.key});

  @override
  State<MoodTrackerScreen> createState() => _MoodTrackerScreenState();
}

class _MoodTrackerScreenState extends State<MoodTrackerScreen> {
  int _selected = 1;
  double _intensity = 7;
  final _notes = TextEditingController();

  static const _moods = [
    _Mood('😊', 'Happy'),
    _Mood('😌', 'Calm'),
    _Mood('😢', 'Sad'),
    _Mood('😰', 'Anxious'),
    _Mood('😴', 'Tired'),
  ];

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.of(context).pop()),
        title: const Text('Mood Tracker'),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.open_in_full_rounded))],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            readOnly: true,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.calendar_today_outlined),
              hintText: 'Today, March 12',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            ),
            onTap: () {},
          ),
          const SizedBox(height: 24),
          Text(
            'How are you feeling? Select the mood that best describes your day.',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(_moods.length, (i) {
              final m = _moods[i];
              final sel = _selected == i;
              return InkWell(
                onTap: () => setState(() => _selected = i),
                borderRadius: BorderRadius.circular(40),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          width: 2,
                          color: sel ? Theme.of(context).colorScheme.primary : Colors.transparent,
                        ),
                      ),
                      child: Text(m.emoji, style: const TextStyle(fontSize: 28)),
                    ),
                    const SizedBox(height: 6),
                    Text(m.label, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              );
            }),
          ),
          const SizedBox(height: 28),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Intensity Level', style: Theme.of(context).textTheme.titleMedium),
              Text('${_intensity.round()}/10', style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          Slider(
            value: _intensity,
            min: 1,
            max: 10,
            divisions: 9,
            label: '${_intensity.round()}',
            onChanged: (v) => setState(() => _intensity = v),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Low', style: Theme.of(context).textTheme.bodySmall),
              Text('High', style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
          const SizedBox(height: 20),
          Text('Add Notes (Optional)', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14)),
          const SizedBox(height: 8),
          TextField(
            controller: _notes,
            maxLines: 4,
            decoration: const InputDecoration(hintText: 'What contributed to this mood?'),
          ),
          const SizedBox(height: 28),
          PrimaryButton(
            label: 'Save Mood Entry',
            icon: Icons.send_rounded,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

class _Mood {
  const _Mood(this.emoji, this.label);
  final String emoji;
  final String label;
}
