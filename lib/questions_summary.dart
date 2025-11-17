
import 'package:flutter/material.dart';

class QuestionsSummary extends StatelessWidget {
  final List<Map<String, Object>> summaryData;

  const QuestionsSummary({
    super.key,
    required this.summaryData,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: SingleChildScrollView(
        child: Column(
          children: summaryData.map((data) {
            return Row(
              children: [
                Text(((data['question_index'] as int) + 1).toString(), 
                  style: TextStyle(
                    fontWeight: FontWeight.bold, 
                    color: Colors.white)),
                Expanded(
                  child: Column(children: [
                    Text(data['question'] as String),
                    SizedBox(height: 5),
                    Text('Your Answer: ${data['chosen_answer']}'),
                    Text('Correct Answer: ${data['correct_answer']}'),
                  ],),
                )
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}