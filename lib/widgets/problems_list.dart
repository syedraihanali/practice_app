import 'package:flutter/material.dart';
import 'package:practice_app/data/problems.dart';
import 'package:practice_app/widgets/problem_tile.dart';

class ProblemsList extends StatelessWidget {
  const ProblemsList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 4),
      itemCount: problems.length,
      itemBuilder: (context, index) {
        return ProblemTile(problem: problems[index]);
      },
    );
  }
}
