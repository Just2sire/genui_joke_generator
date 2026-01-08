import "package:flutter/material.dart";

class RiddleCard extends StatelessWidget {
  const RiddleCard({required this.question, required this.answer, super.key});

  final String question;
  final String answer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      constraints: const BoxConstraints(maxWidth: 400),
      decoration: BoxDecoration(border: Border.all()),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Text(question, style: theme.textTheme.titleMedium),
          Text(answer, style: theme.textTheme.titleSmall),
        ],
      ),
    );
  }
}
