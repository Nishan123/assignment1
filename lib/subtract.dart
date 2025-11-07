import 'package:first_assignment/custom_button.dart';
import 'package:first_assignment/custom_text_field.dart';
import 'package:flutter/material.dart';

class Subtract extends StatefulWidget {
  const Subtract({super.key});

  @override
  State<Subtract> createState() => _SubtractState();
}

class _SubtractState extends State<Subtract> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  int diff = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sub Two Int")),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal:22),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 40,
          
            children: [
              Text(
                diff.toString(),
                style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
              ),
              Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: firstController,
                      hintText: "First Number",
                    ),
                  ),
                  Expanded(
                    child: CustomTextField(
                      controller: secondController,
                      hintText: "Second Number",
                    ),
                  ),
                ],
              ),
              CustomButton(
                onTap: () {
                  setState(() {
                    diff =
                        int.parse(firstController.text) -
                        int.parse(secondController.text);
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}