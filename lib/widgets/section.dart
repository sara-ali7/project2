import 'package:flutter/material.dart';

class SectionCard extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String? highlightWord;
  final Widget child;

  const SectionCard({
    super.key,
    required this.eyebrow,
    required this.title,
    this.highlightWord,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final mutedColor = colors.onSurface.withValues(alpha: 0.65);

    return SizedBox(
      width: double.infinity,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '• ${eyebrow.toUpperCase()}',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.4,
                  color: mutedColor,
                ),
              ),
              const SizedBox(height: 6),
              Text.rich(
                TextSpan(
                  text: title,
                  children: [
                    if (highlightWord != null)
                      TextSpan(
                        text: ' $highlightWord',
                        style: TextStyle(color: colors.primary),
                      ),
                  ],
                ),
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 14),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

