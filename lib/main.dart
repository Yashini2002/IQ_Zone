import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:iqzone_app/Views/login_screen.dart';
import 'package:iqzone_app/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(), // ✅ First screen will be HomePage
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 206, 222), // you can set background color
      body: Center(
        child: GestureDetector(
          onTap: () {
            // Navigate to login page on logo click
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ✅ Replace with your logo image
              Image.asset(
                "assets/logo.jpg", // put your logo in assets
                height: 300,
                width: 300,
              ),
              const SizedBox(height: 20),
              const Text(
                "Tap Logo to Continue",
                style: TextStyle(color: Colors.blueGrey,fontSize: 10, fontWeight: FontWeight.bold),
              )
            ],
          ),
        ),
      ),
    );
  }
}




// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:iqzone_app/Views/login_screen.dart';
// import 'package:iqzone_app/Views/nav_bar_category_selection_screen.dart';
// import 'package:iqzone_app/firebase_options.dart';


// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );
//   runApp(const QuizApp());
// }

// class QuizApp extends StatelessWidget {
//   const QuizApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: StreamBuilder(stream: FirebaseAuth.instance.authStateChanges(), 
//       builder: (context,snapshot){
//         if(snapshot.connectionState == ConnectionState.active){
//           if(snapshot.hasData){
//             return NavBarCategorySelectionScreen();
//           }else{
//             return LoginScreen();
//           }
//         }
//         return Scaffold(
//           body:Center(
//             child: CircularProgressIndicator(),
//           ),
//         );
//       }
//     )
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:iqzone_app/Data/existing_data.dart';
// import 'package:iqzone_app/Views/login_screen.dart';
// import 'package:iqzone_app/firebase_options.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );
//   runApp(const UploadDataInFirebase());
// }

// class QuizApp extends StatelessWidget {
//   const QuizApp({super.key});

//       @override
//     Widget build(BuildContext context) { 
//         return const MaterialApp(
//           debugShowCheckedModeBanner: false,
//           home: LoginScreen(),
//         );

//     }

// }

//   @override
//   Widget build(BuildContext context){
//     return MaterialApp(
//       home:Scaffold(
//         body: Center(
//           child: ElevatedButton(
//             onPressed: (){
//               uploadQuestionsToFirebase();
//             }, 
//             child: const Text("Upload data"),
//             ),
//         ),
//       )
//     );
//   }
// }