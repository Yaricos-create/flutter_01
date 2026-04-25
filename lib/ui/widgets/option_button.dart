import 'package:flutter/material.dart';

enum OptionState { normal, selectedCorrect, selectedWrong, revealedCorrect }

class OptionButton extends StatelessWidget {
  final String text;
  final OptionState optionState;
  final VoidCallback? onTap;

  const OptionButton({
    super.key,
    required this.text,
    required this.optionState,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: _backgroundColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _borderColor, width: 2),
          boxShadow: [
            BoxShadow(
              color: _borderColor.withValues(alpha: 0.15),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: _textColor,
                  height: 1.4,
                ),
              ),
            ),
            if (optionState == OptionState.selectedCorrect ||
                optionState == OptionState.revealedCorrect)
              const Icon(Icons.check_circle, color: Color(0xFF4CAF50), size: 24),
            if (optionState == OptionState.selectedWrong)
              const Icon(Icons.cancel, color: Color(0xFFE53935), size: 24),
          ],
        ),
      ),
    );
  }

  Color get _backgroundColor {
    switch (optionState) {
      case OptionState.normal:
        return const Color(0xFF1E1E2E);
      case OptionState.selectedCorrect:
      case OptionState.revealedCorrect:
        return const Color(0xFF1B3D2F);
      case OptionState.selectedWrong:
        return const Color(0xFF3D1B1B);
    }
  }

  Color get _borderColor {
    switch (optionState) {
      case OptionState.normal:
        return const Color(0xFF3A3A5C);
      case OptionState.selectedCorrect:
      case OptionState.revealedCorrect:
        return const Color(0xFF4CAF50);
      case OptionState.selectedWrong:
        return const Color(0xFFE53935);
    }
  }

  Color get _textColor {
    switch (optionState) {
      case OptionState.normal:
        return Colors.white70;
      case OptionState.selectedCorrect:
      case OptionState.revealedCorrect:
        return Colors.white;
      case OptionState.selectedWrong:
        return Colors.white;
    }
  }
}
