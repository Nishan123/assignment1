import 'package:first_assignment/custom_button.dart';
import 'package:flutter/material.dart';

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int value = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Counter")),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                value.toString(),
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),
              Row(
                spacing: 18,
                children: [
                  Expanded(
                    child: CustomButton(
                      onTap: () {
                        setState(() {
                          value++;
                        });
                      },
                      text: "Add",
                    ),
                  ),
                  Expanded(
                    child: CustomButton(
                      onTap: () {
                        setState(() {
                          value--;
                        });
                      },
                      text: "Subtract",
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
