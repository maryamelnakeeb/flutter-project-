
import 'dart:developer';

import 'package:flutter/material.dart';

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  @override
  Widget build(BuildContext context) {
    int counter = 10;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('counter'),
        ),

        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$counter'),
            

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () {
                    log('on add reset');
                    counter++;
                    setState(() {});
                  },
                  icon: Icon(Icons.add ,color: Colors.white,),
                  style: IconButton.styleFrom(backgroundColor: const Color.fromARGB(255, 80, 75, 231)),

                ),

                SizedBox(width: 20),

                IconButton(
                  onPressed: () {
                    log('on minus pressd');
                    counter--;
                    setState(() {});
                  },
                  icon: Icon(Icons.remove ,color: Colors.white,),
                  style: IconButton.styleFrom(backgroundColor: const Color.fromARGB(255, 176, 35, 35)),
                ),
                SizedBox(width: 20),
                IconButton(
                  onPressed: () {
                    log("on reset pressed");
                    counter = 0;
                    setState(() {});
                  },
                  icon: Icon(Icons.restore ,color: Colors.white,),
                  style: IconButton.styleFrom(backgroundColor: Colors.green),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
