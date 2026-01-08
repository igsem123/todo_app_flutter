import 'package:flutter/material.dart';

class ReusableButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;

  const ReusableButton({super.key, required this.text, required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.primary),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 8,
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.onPrimary),
            Text(text, style: TextStyle(color: Theme.of(context).colorScheme.onPrimary)),
          ],
        ),
      ),
    );
  }
}
