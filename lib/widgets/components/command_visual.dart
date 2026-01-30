import 'package:flutter/material.dart';
import '../models/command_label.dart';

class CommandVisual extends StatelessWidget {
  final CommandLabel? command;
  const CommandVisual({this.command});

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
