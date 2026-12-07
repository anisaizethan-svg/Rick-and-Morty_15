import 'package:flutter/material.dart';

import '../../data/models/character.dart';
import 'character_status.dart';

class CustomListTile extends StatelessWidget {
  const CustomListTile({super.key, required this.character});

  final Character character;

  @override
  Widget build(BuildContext context) {
    const imageSize = 104.0;
    return Material(
      color: Theme.of(context).cardColor,
      borderRadius: BorderRadius.circular(8),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Image.network(
            character.image,
            width: imageSize,
            height: imageSize,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const SizedBox.square(
              dimension: imageSize,
              child: Icon(Icons.broken_image_outlined, color: Colors.white54),
            ),
          ),
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: imageSize),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      character.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    CharacterStatus(status: character.status),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Expanded(child: _detail('Species', character.species)),
                        const SizedBox(width: 8),
                        Expanded(child: _detail('Gender', character.gender)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detail(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Color(0xFFBDBDBD), fontSize: 12),
        ),
        Text(value, maxLines: 1, overflow: TextOverflow.ellipsis),
      ],
    );
  }
}
