import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/command_label.dart';
import '../../providers/voice_trainer.dart';

class StatusCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final trainer = context.watch<VoiceTrainer>();
    final cmd = trainer.lastCommand;
    final conf = trainer.lastConfidence;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: cmd != null
                ? [Colors.indigo.shade400, Colors.indigo.shade700]
                : [Colors.grey.shade300, Colors.grey.shade200],
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              blurRadius: 12,
              color: Colors.black.withOpacity(0.12),
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            _CommandVisualWidget(command: cmd),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cmd != null ? cmd.display : 'Aguardando comando',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Confiança: ${conf.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CommandVisualWidget extends StatelessWidget {
  final CommandLabel? command;
  const _CommandVisualWidget({this.command});

  @override
  Widget build(BuildContext context) {
    IconData icon = Icons.circle_outlined;
    Color color = Colors.white;
    switch (command) {
      case CommandLabel.up:
        icon = Icons.arrow_upward_rounded;
        color = Colors.lightBlueAccent;
        break;
      case CommandLabel.down:
        icon = Icons.arrow_downward_rounded;
        color = Colors.tealAccent;
        break;
      case CommandLabel.left:
        icon = Icons.arrow_back_rounded;
        color = Colors.orangeAccent;
        break;
      case CommandLabel.right:
        icon = Icons.arrow_forward_rounded;
        color = Colors.pinkAccent;
        break;
      case CommandLabel.on:
        icon = Icons.flash_on_rounded;
        color = Colors.yellowAccent;
        break;
      case CommandLabel.off:
        icon = Icons.power_settings_new_rounded;
        color = Colors.redAccent;
        break;
      default:
        icon = Icons.record_voice_over_rounded;
        color = Colors.white;
    }
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutBack,
      width: 72,
      height: 72,
      decoration: BoxDecoration(
        color: color.withOpacity(0.18),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.7), width: 2),
      ),
      child: Icon(icon, color: Colors.white, size: 38),
    );
  }
}
