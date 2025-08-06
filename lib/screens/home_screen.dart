import 'package:flutter/material.dart';
import 'package:practice_app/widgets/bottom_nav.dart';
import 'package:practice_app/widgets/heading.dart';
import 'package:practice_app/widgets/problems_list.dart';
import 'package:practice_app/widgets/suggested.dart';
import 'package:practice_app/widgets/type_card_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          Heading(),
          const SizedBox(height: 24),
          Container(
            padding: EdgeInsets.only(top: 12),
            height: MediaQuery.of(context).size.height * 0.75,
            color: Colors.grey[100],
            child: Column(
              children: [
                TypeCardView(),
                Padding(
                  padding: const EdgeInsets.only(right: 16, top: 16, left: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Recent Problems",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      TextButton(onPressed: () {}, child: Text("View All")),
                    ],
                  ),
                ),
                Expanded(
                  child: ProblemsList(),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 16, top: 16, left: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Suggested For You",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      TextButton(onPressed: () {}, child: Text("View All")),
                    ],
                  ),
                ),
                Expanded(
                  child: SuggestedProblems(),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const BottomNav(),
    );
  }
}
