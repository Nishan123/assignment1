import 'package:first_assignment/custom_button.dart';
import 'package:first_assignment/custom_text_field.dart';
import 'package:flutter/material.dart';

class AreaSquare extends StatefulWidget {
  const AreaSquare({super.key});

  @override
  State<AreaSquare> createState() => _AreaSquareState();
}

class _AreaSquareState extends State<AreaSquare> {
  int area = 0;
  final TextEditingController lengthController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Area of Square")),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 22),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 40,

            children: [
              Text(
                area.toString(),
                style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
              ),
              CustomTextField(
                controller: lengthController,
                hintText: "Enter Length of any side",
              ),
              CustomButton(
                onTap: () {
                  setState(() {
                    area =
                        int.parse(lengthController.text) *
                        int.parse(lengthController.text);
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
