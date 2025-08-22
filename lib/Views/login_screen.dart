import 'package:flutter/material.dart';
import 'package:iqzone_app/Widgets/my_button.dart';
// Make sure you have SignupScreen file created and imported properly
import 'package:iqzone_app/Views/signup_screen.dart';
import 'package:iqzone_app/Service/auth_service.dart';
import 'package:iqzone_app/Widgets/snackbar.dart';
import 'nav_bar_category_selection_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoading = false;
  bool isPasswordHidden = true;
  final AuthService _authService = AuthService();

  //signup function to handle user registration
  void _login() async {
    setState(() {
      isLoading = true;
    });
    //call the method
    final result = await _authService.loginUser(
      email: emailController.text, 
      password: passwordController.text, 
    );
    if (result == "success"){
      setState(() {
        isLoading = false;
      });
      //navigate to the next screen with essage
      
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const NavBarCategorySelectionScreen(),
          ),
        
      );
    }  else{
      setState(() {
        isLoading = false;
      });
      showSnackBAR(context, "Signup Failed: $result");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              Image.asset("assets/login.jpg"),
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

              // Login button
              isLoading
                  ? const Center(
                    child: CircularProgressIndicator(),
                    )
                  :SizedBox(
                    width: double.infinity,
                    child: MyButton(
                      onTap: _login,
                      buttontext: "Login",
                    ),
                  ),
              const SizedBox(height: 20),

              // Signup link
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Text(
                    "Don't have an account?",
                    style: TextStyle(fontSize: 18),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignupScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      " Signup here",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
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
