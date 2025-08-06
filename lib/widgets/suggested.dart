import 'package:flutter/material.dart';
import 'package:practice_app/data/problems.dart';
import 'package:practice_app/widgets/problem_tile.dart';

class SuggestedProblems extends StatelessWidget {
  const SuggestedProblems({super.key});

  @override
  Widget build(BuildContext context) {
    final suggestedProblems = problems.where((p) => p.isSuggested == true).toList();
    return ListView.builder(
      padding: const EdgeInsets.only(top: 4),
      itemCount: suggestedProblems.length,
      itemBuilder: (context, index) {
        return ProblemTile(
          problem: suggestedProblems[index],
          showSuggested: true,
        );
      },
    );
  }
}
