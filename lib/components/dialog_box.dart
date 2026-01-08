import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:todo_app/components/reusable_button.dart';

class DialogBox extends StatelessWidget {
  final TextEditingController controllerForTaskNaming;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  const DialogBox({super.key, required this.controllerForTaskNaming, required this.onSave, required this.onCancel});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Theme.of(context).colorScheme.surface,
      content: Container(
        height: 300,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // form inputs
            Text(
              "Fill the form below:",
              textAlign: TextAlign.left,
              style: TextStyle(fontSize: 18, color: Theme.of(context).colorScheme.primary),
            ),
            TextField(
              decoration: InputDecoration(
                hintText: "Type the new task...",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
              ),
              controller: controllerForTaskNaming,
            ),

            // rows of buttons, with a save and cancel button
            Row(
              children: [
                ReusableButton(text: "Cancel", icon: Icons.cancel_outlined, onPressed: onCancel),
                ReusableButton(text: "Save", icon: Icons.check, onPressed: onSave),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
