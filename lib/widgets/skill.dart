import 'package:flutter/material.dart';

class SkillChip extends StatelessWidget {
  final String label;

  const SkillChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Chip(
      label: Text(label),
      backgroundColor: colors.secondaryContainer,
      labelStyle: TextStyle(
        color: colors.onSecondaryContainer,
        fontWeight: FontWeight.w500,
      ),
      shape: StadiumBorder(
        side: BorderSide(color: colors.outlineVariant),
      ),
    );
  }
}

