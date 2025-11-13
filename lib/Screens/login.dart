import 'package:chat_app/Auth/auth_services.dart';
import 'package:chat_app/Utils/Button/input_button.dart';
import 'package:chat_app/Utils/FormField/inputFormField.dart';
import 'package:chat_app/Utils/routes/route_names.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  AuthService authService = AuthService();

  void login() async {
    try {
      await authService.signIn(_emailController.text, _passwordController.text);
    } catch (e) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(title: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: height - kToolbarHeight),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 10,
              children: [
                // Welcome Message
                Center(
                  child: Text(
                    'Welcome Back',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.inversePrimary,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                // Input Fields
                InputFormField(
                  hintText: 'Email',
                  controller: _emailController,
                  fieldIcon: Icon(Icons.email_outlined),
                  value: false,
                ),
                SizedBox(height: 10),
                InputFormField(
                  hintText: 'Password',
                  controller: _passwordController,
                  fieldIcon: Icon(Icons.lock_outline),
                  value: true,
                ),
                SizedBox(height: 20),
                // Login Button
                InputButton(
                  onPressed: () {
                    login();
                  },
                  title: 'Login',

                ),
                //Register
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Don\'t have an account?'),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, RoutesNames.signUp);
                      },
                      child: Text('Register'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
