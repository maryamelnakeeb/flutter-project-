import 'dart:developer';

import 'package:day4/bmiResult.dart';
import 'package:flutter/material.dart';

class Bmiscreen extends StatefulWidget {
  const Bmiscreen({super.key});

  @override
  State<Bmiscreen> createState() => _BmiscreenState();
}

class _BmiscreenState extends State<Bmiscreen> {
  int weight = 50;
  int age = 22;
  double height = 160;
  bool isMaleActive = false;
  bool isFemaleActive = false;
  double bmi = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xff0A0E21),
        appBar: AppBar(
          backgroundColor: Color(0xff1A1F38),
          centerTitle: true,
          title: Text(
            'BMI Calculater',
            style: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          isFemaleActive = true;
                          isMaleActive = false;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: !isFemaleActive
                              ? Color(0xff1A1F38)
                              : Colors.pink,
                        ),
                        child: Column(
                          children: [
                            Icon(Icons.female, size: 68, color: Colors.white),
                            SizedBox(height: 15),
                            Text(
                              'Female',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          isMaleActive = true;
                          isFemaleActive = false;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: !isMaleActive
                              ? Color(0xff1A1F38)
                              : Colors.blue,
                        ),
                        child: Column(
                          children: [
                            Icon(Icons.male, size: 68, color: Colors.white),
                            SizedBox(height: 15),
                            Text(
                              'Male',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Color(0xff1A1F38),
                    border: BoxBorder.all(
                      color: Colors.red,
                      width: 1,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: Column(
                    spacing: 10,
                    children: [
                      Text(
                        'Height(cm)',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        height.toStringAsFixed(1),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Slider(
                        value: height,
                        min: 140,
                        max: 220,
                        onChanged: (value) {
                          log('Value== $value');
                          setState(() {
                            height = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
              Spacer(),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Color(0xff1A1F38),
                        ),
                        child: Column(
                          spacing: 16,
                          children: [
                            Text(
                              'Weight',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              weight.toString(),
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              spacing: 8,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      weight++;
                                    });
                                  },
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.white,
                                  ),

                                  icon: Icon(
                                    Icons.add,
                                    color: Colors.black,
                                    size: 30,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      weight--;
                                    });
                                  },
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.white,
                                  ),

                                  icon: Icon(
                                    Icons.remove,
                                    color: Colors.black,
                                    size: 30,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  /////////////////////////////////////////////////////////////
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16),

                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Color(0xff1A1F38),
                        ),
                        child: Column(
                          spacing: 16,
                          children: [
                            Text(
                              'Age',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '$age',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              spacing: 8,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      age++;
                                    });
                                  },
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.white,
                                  ),

                                  icon: Icon(
                                    Icons.add,
                                    color: Colors.black,
                                    size: 30,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      age--;
                                    });
                                  },
                                  style: IconButton.styleFrom(
                                    backgroundColor: Colors.white,
                                  ),

                                  icon: Icon(
                                    Icons.remove,
                                    color: Colors.black,
                                    size: 30,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Spacer(),
              ElevatedButton(
                onPressed: () {
                  log(
                    'weight:  $weight, height:${height.toStringAsFixed(1)},age: $age',
                  );
                  bmi = weight / (height * height / 10000);
                  log('bmi = $bmi');
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return Bmiresult(bmi: bmi,);
                      },
                    ),
                  );
                },
                style: IconButton.styleFrom(
                  backgroundColor: Colors.red,
                  minimumSize: Size(double.infinity, 84),
                ),
                child: Text(
                  'Calculate',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
