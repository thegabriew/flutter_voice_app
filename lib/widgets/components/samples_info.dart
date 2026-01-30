import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/command_label.dart';
import '../../models/training_sample.dart';
import '../../providers/voice_trainer.dart';

class SamplesInfo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final samples = context.select<VoiceTrainer, List<TrainingSample>>((v) => v.samples);
    final countByLabel = <CommandLabel, int>{};
    for (final c in CommandLabel.values) {
      countByLabel[c] = samples.where((s) => s.label == c).length;
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Wrap(
        spacing: 12,
        runSpacing: 8,
        children: countByLabel.entries
            .map(
              (e) => Chip(
                label: Text('${e.key.display}: ${e.value}'),
                avatar: const Icon(Icons.mic, size: 18),
              ),
            )
            .toList(),
      ),
    );
  }
}
