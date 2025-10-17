import 'package:flutter/material.dart';

class AppModal extends StatelessWidget {
  final bool isOpen;
  final VoidCallback? onClose;
  final Widget? child;

  const AppModal({super.key, required this.isOpen, this.onClose, this.child});

  @override
  Widget build(BuildContext context) {
    if (!isOpen) return const SizedBox.shrink();
    return Stack(
      children: [
        GestureDetector(
          onTap: onClose,
          child: Container(
            color: const Color.fromRGBO(0, 0, 0, 0.5),
            width: double.infinity,
            height: double.infinity,
          ),
        ),
        Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 600),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (child != null) child!,
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: onClose,
                    child: const Text('Close'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
