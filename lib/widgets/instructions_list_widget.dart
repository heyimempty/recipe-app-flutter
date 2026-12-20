import 'package:flutter/material.dart';

class InstructionsList extends StatelessWidget {
  final List<String> steps;
  const InstructionsList(this.steps, {super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Color(0xFF70B9BE);

    return ListView.builder(
      itemCount: steps.length,
      itemBuilder: (context, index) {
        final stepNumber = index + 1;
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: backgroundColor,
            child: Text(
              stepNumber.toString(),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          title: Text(steps[index]),
        );
      },
    );
  }
}
