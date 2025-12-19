import 'package:day4/bmiScreen.dart';
import 'package:day4/counter.dart';
import 'package:day4/profile_body.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());

}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Bmiscreen(),
    );
  }
}
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(
//           backgroundColor: Colors.white,
//           leading: Icon(Icons.arrow_back, color: Colors.black),
//           centerTitle: true,
//           title: Text(
//             "My Profile",
//             style: TextStyle(
//               color: Colors.black,
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           actions: [
//             Icon(Icons.settings, color: Colors.black),
//             SizedBox(width: 12),
//           ],
//         ),
//        body: SafeArea(
//   child: Column(
//     children: [
//       Expanded(
//         child: Container(
//           margin: const EdgeInsets.all(16),
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(25),
//           ),
//           child: SingleChildScrollView(
//             child: Column(

//               children: [
               
//                 Row(
//                   children: [
//                     CircleAvatar(
//                   radius: 45,
//                   backgroundImage: AssetImage(
//                     "assets/gg.png",
//                   ),
//                 ),

//                 SizedBox(height: 10),

               
//                Column(
//                 children: [ Text(
//                   "Rana Mosalam",
//                   style: TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),

               
//                 Text(
//                   "ranaragab12@gmail.com",
//                   style: TextStyle(color: Colors.grey),
//                 ),
// ],
//                ),
//                   ],

//                 ),
//                 SizedBox(height: 10),

//                 ElevatedButton(
//                   onPressed: () {},
//                   child: Text("Edit Profile"),
//                 ),

//                 SizedBox(height: 20),
//                 Divider(),
//                 ProfileBody(),

                
               
                
                
                
                
//               ],
//             ),
//           ),
//         ),
//       ),
//     ],
//   ),
// ),
//       ),
//     );
//   }
// }
