import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/components/status_card.dart';
import '../widgets/components/samples_info.dart';
import '../widgets/panels/training_panel.dart';
import '../widgets/panels/listening_panel.dart';
import '../widgets/panels/threshold_slider.dart';
import '../providers/voice_trainer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final trainer = context.watch<VoiceTrainer>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comandos de Voz IA'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Limpar amostras',
            onPressed: trainer.samples.isEmpty ? null : trainer.clearSamples,
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          StatusCard(),
          const SizedBox(height: 12),
          SamplesInfo(),
          const Divider(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                children: [
                  const TrainingPanel(),
                  const SizedBox(height: 16),
                  const ListeningPanel(),
                  const SizedBox(height: 16),
                  ThresholdSlider(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
