import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:iqzone_app/Service/auth_service.dart';
import 'package:iqzone_app/Widgets/my_button.dart';
import 'package:iqzone_app/Widgets/snackbar.dart';
import 'package:iqzone_app/Views/login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoading = false;
  bool isPasswordHidden = true;
  final AuthService _authService = AuthService();

  //signup function to handle user registration
  void _signUp() async {
    setState(() {
      isLoading = true;
    });
    Uint8List? profileImageBytes;
    //call the method
    final result = await _authService.signUpUser(
      email: emailController.text, 
      password: passwordController.text, 
      name:nameController.text,
      profileImage: profileImageBytes,
    );
    if (result == "success"){
      setState(() {
        isLoading = false;
      });
      //navigate to the next screen with essage
      showSnackBAR(context, "Signup successful! Now turn to Login");
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const LoginScreen(),
        ),
      );
    }  else{
      setState(() {
        isLoading = false;
      });
      showSnackBAR(context, "Signup Failed: $result");
    }
  }

  //   String res = await _authService.signUpUser(
  //     email: emailController.text.trim(),
  //     password: passwordController.text.trim(),
  //     name: nameController.text.trim(),
  //   );

  //   if (res == "success") {
  //     Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(
  //         builder: (context) => const LoginScreen(),
  //       ),
  //     );
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text(res)),
  //     );
  //   }

  //   setState(() {
  //     isLoading = false;
  //   });
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              Image.asset("assets/signup.jpg"),

              const SizedBox(height: 20),

              // Input field for name
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              // Input field for email
              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              // Input field for password
              TextField(
                controller: passwordController,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isPasswordHidden = !isPasswordHidden;
                      });
                    },
                    icon:  Icon(isPasswordHidden ?Icons.visibility_off : Icons.visibility),
                  ),
                ),
                obscureText: isPasswordHidden,
              ),

              const SizedBox(height: 20),

              // For signup button
              isLoading 
                  ? const Center(child: CircularProgressIndicator(),
                    )
                  : SizedBox(
                      width: double.infinity,
                      child: MyButton(
                        color: Colors.green,
                        onTap: _signUp, 
                        buttontext: "Signup"),
                  ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text(
                    "Already have an account?",
                    style: TextStyle(fontSize: 18),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      " Login here",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                        letterSpacing: -1,
                      ),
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
