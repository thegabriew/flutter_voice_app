import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/command_label.dart';
import '../../providers/voice_trainer.dart';

class TrainButton extends StatelessWidget {
  final CommandLabel label;
  final bool isRecording;
  final VoidCallback onStart;
  final VoidCallback onStop;
  
  const TrainButton({
    required this.label,
    required this.isRecording,
    required this.onStart,
    required this.onStop,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPressStart: (_) => onStart(),
      onLongPressEnd: (_) => onStop(),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isRecording ? Colors.indigo.shade300 : Colors.indigo.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isRecording ? Colors.indigo : Colors.indigo.shade100,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.mic, color: isRecording ? Colors.white : Colors.indigo),
            const SizedBox(width: 6),
            Text(
              label.display,
              style: TextStyle(
                color: isRecording ? Colors.white : Colors.indigo.shade900,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
