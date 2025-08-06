// lib/cards/types_card.dart

import 'package:flutter/material.dart';
import '../models/types_model.dart';

class TypesCard extends StatelessWidget {
  final TypesModel type;

  const TypesCard({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: type.color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(type.icon, size: 32, color: Colors.black54),
          const SizedBox(height: 12),
          Text(
            type.title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Text(
            type.subtitle,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
