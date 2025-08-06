import 'package:flutter/material.dart';
import 'package:practice_app/data/problem_types.dart';
import 'package:practice_app/widgets/types_card.dart';

class TypeCardView extends StatelessWidget {
  const TypeCardView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: typesList.length,
        itemBuilder: (context, index) {
          return Row(
            children: [
              TypesCard(type: typesList[index]),
              const SizedBox(width: 2),
            ],
          );
        },
      ),
    );
  }
}
