import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/voice_trainer.dart';

class ThresholdSlider extends StatelessWidget {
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
              'Limiar de confiança',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Slider(
              min: 0.4,
              max: 0.95,
              divisions: 11,
              value: trainer.confidenceThreshold,
              label: trainer.confidenceThreshold.toStringAsFixed(2),
              onChanged: trainer.setThreshold,
            ),
            Text(
              'Aumente para reduzir falsos positivos; diminua para maior sensibilidade.',
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }
}
