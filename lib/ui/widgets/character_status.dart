import 'package:flutter/material.dart';

class CharacterStatus extends StatelessWidget {
  const CharacterStatus({super.key, required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status.toLowerCase()) {
      'alive' => Colors.greenAccent.shade400,
      'dead' => Colors.redAccent,
      _ => const Color(0xFFBDBDBD),
    };
    return Row(
      children: [
        Icon(Icons.circle, color: color, size: 8),
        const SizedBox(width: 5),
        Expanded(
          child: Text(status, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}
