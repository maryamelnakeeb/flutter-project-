import 'package:flutter/material.dart';

class Bmiresult extends StatelessWidget {
  const Bmiresult({super.key, required this.bmi});
  final double bmi;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0A0E21),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
        backgroundColor: Color(0xff1A1F38),
        title: Text(
          'BMI Result ',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
      body: Center(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 16),
          width: double.infinity,
          height: 300,
          decoration: BoxDecoration(
            color: Color(0xff1A1F38),
            borderRadius: BorderRadius.circular(15),
            border: BoxBorder.all(
              color: Colors.red,
              width: 1,
              style: BorderStyle.solid,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                getBmiAnalysis(bmi: bmi),
                style: TextStyle(
                  color:getBmiAnalysisColor(bmi: bmi),
                  fontSize: 36,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                bmi.toStringAsFixed(1),
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w700,
                  color: getBmiAnalysisColor(bmi: bmi),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String getBmiAnalysis({required double bmi}) {
    return switch (bmi) {
      < 18 => 'Under Weight',
      >= 18 && < 25 => 'Normal',
      >= 25 => 'Over Weight',
      _ => 'Unknown',
    };
  }

  Color? getBmiAnalysisColor({required double bmi}) {
    return switch (bmi) {
    
      < 18 => Colors.white,

      >= 18 && < 25 => Colors.green,
      >= 25 => Colors.amber,
      _ => Colors.red,
    };
  }
}
