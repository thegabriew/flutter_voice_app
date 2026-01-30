import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/command_label.dart';
import '../../providers/voice_trainer.dart';
import '../components/train_button.dart';

class TrainingPanel extends StatelessWidget {
  const TrainingPanel();

  @override
  Widget build(BuildContext context) {
    final trainer = context.watch<VoiceTrainer>();
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Treinar comandos',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: CommandLabel.values
                  .map(
                    (c) => TrainButton(
                      label: c,
                      isRecording: trainer.isRecording && trainer._pendingLabel == c,
                      onStart: () => trainer.startRecording(c),
                      onStop: () => trainer.stopRecording(saveSample: true),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 8),
            Text(
              trainer.isRecording
                  ? 'Gravando... fale claramente o comando.'
                  : 'Toque e segure para gravar cada comando. Colete 5+ amostras.',
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }
}
