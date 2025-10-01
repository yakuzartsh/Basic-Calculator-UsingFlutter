import 'package:flutter/material.dart';
import 'package:basical/screens/calculator_screen.dart';

void main() {
  runApp(const MyApp());
}

// Class name should start with capital letter by convention
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Basic Calculator",
      theme: ThemeData.dark(
        useMaterial3: true,
       
      ),
      
      color: Colors.amber,
      home: const HomeScreen(), // ✅ move UI into a separate widget
    );
  }
}

// ✅ This widget is inside MaterialApp, so context will have a Navigator
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Page")),
      backgroundColor: Colors.grey[900],
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          
          children: [
            
            
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CalculatorScreen()),
                  );
                },
                child: const Text("Goto Calculator Page"),
                
              ),
            ),
          ],
        ),
      ),
    );
  }
}









































// import 'package:basical/screens/calculator_screen.dart';
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: " Calculator",
//       color: Colors.amber,
//       home: Scaffold(   // ✅ FIX: use Scaffold here
//         appBar: AppBar(
//           title: const Text("Home Page"),
//         ),
//         body: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text(
//               "Hello World",
//               style: TextStyle(
//                 fontSize: 30,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.blue,
//               ),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) =>  const CalculatorScreen()),
//                 );
//               },
//               child: const Text("Goto Calculator Page"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


















// // import 'package:basical/screens/calculator_screen.dart';
// // import  'package:flutter/material.dart';

// // void main(){
// //   runApp(myApp());
// // }

// // class myApp extends StatelessWidget {
// //   const myApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       title: "Basic Calculator",
// //       color: Colors.amber,
// //       home: Column(
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         children: [
// //           Text("Hello World",style: TextStyle(
// //             fontSize: 30,
// //             fontWeight: FontWeight.bold,
// //             color: Colors.blue
// //           ),),
         
// //           SizedBox(height: 20,),
// //           ElevatedButton(onPressed: (){
// //             Navigator.push(context, MaterialPageRoute(builder: (_)=> CalculatorScreen()));
// //           }, 
// //           child: Text("Goto Calculator Page")
          
          
// //           )
// //         ],
      
// //       ),
// //     );
// //   }
// // }