import 'package:flutter/material.dart';
import 'package:first_assignment/custom_button.dart';
import 'package:first_assignment/custom_text_field.dart';

class AreaCircle extends StatefulWidget {
  const AreaCircle({super.key});

  @override
  State<AreaCircle> createState() => _AreaCircleState();
}

class _AreaCircleState extends State<AreaCircle> {
  double area = 0;
  final TextEditingController radiusController = TextEditingController();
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
                area.toStringAsFixed(4),
                style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
              ),
              CustomTextField(
                controller: radiusController,
                hintText: "Enter Radius of Circle",
              ),
              CustomButton(
                onTap: () {
                  setState(() {
                    area =
                        3.141592653589793 *
                        (int.parse(radiusController.text) *
                            int.parse(radiusController.text));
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
