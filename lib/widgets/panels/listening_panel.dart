import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/voice_trainer.dart';

class ListeningPanel extends StatelessWidget {
  const ListeningPanel();

  @override
  Widget build(BuildContext context) {
    final trainer = context.watch<VoiceTrainer>();
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Reconhecimento em tempo quase real',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Após treinar, inicie o reconhecimento. Um limiar de confiança '
                    'ajuda a evitar falsos positivos.',
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              icon: Icon(trainer.isListening ? Icons.stop : Icons.play_arrow),
              label: Text(trainer.isListening ? 'Parar' : 'Iniciar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: trainer.isListening ? Colors.redAccent : Colors.indigo,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                trainer.isListening ? trainer.stopListening() : trainer.startListening();
              },
            ),
          ],
        ),
      ),
    );
  }
}
