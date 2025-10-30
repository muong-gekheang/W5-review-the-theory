import 'package:flutter/material.dart';


void main() {
 
  runApp(
    MaterialApp(
      home: Center(
        child: Column(
          children: [
            GradientButton(text: "Hello1", start: Colors.blue, end: Colors.red),
            GradientButton(text: "Hello2", start: Colors.blue, end: Colors.red),
            GradientButton(text: "Hello3", start: Colors.blue, end: Colors.red),
          ],)
        )
      )
    );

}

class GradientButton extends StatelessWidget {
  final String text;
  final Color start;
  final Color end;

  const GradientButton({super.key, required this.text,required this.start, required this.end});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(colors: [start, end])
      ),
      child: Center(
        child: Text(text, style: TextStyle(fontSize: 35))
      )
    );
  }

}