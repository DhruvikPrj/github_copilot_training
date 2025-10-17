import 'package:flutter/material.dart';

enum ButtonVariant { primary, secondary, danger }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final ButtonVariant variant;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = ButtonVariant.primary,
  });

  Color _bgColor() {
    switch (variant) {
      case ButtonVariant.secondary:
        return Colors.grey;
      case ButtonVariant.danger:
        return Colors.red;
      case ButtonVariant.primary:
        return Colors.blue;
    }
  }

  Color _textColor() => Colors.white;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: _bgColor(),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: onPressed,
      child: Text(label, style: TextStyle(color: _textColor())),
    );
  }
}
