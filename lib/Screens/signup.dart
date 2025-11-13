import 'package:chat_app/Auth/auth_services.dart';
import 'package:chat_app/Utils/Button/input_button.dart';
import 'package:chat_app/Utils/FormField/inputFormField.dart';
import 'package:chat_app/Utils/routes/route_names.dart';
import 'package:flutter/material.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  AuthService authService = AuthService();

  void createUser(BuildContext context) async {
    if (_passwordController.text != _confirmPasswordController.text) {
      return showDialog(
        context: context,
        builder: (context) =>
            AlertDialog(title: Text('Passwords do not match')),
      );
    }

    try {
      await authService.signUp(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );

      // Remove the signup page from stack
      Navigator.of(context).pop(); // or pop until AuthGate
      // AuthGate will rebuild automatically → HomeScreen
    } catch (e) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(title: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Welcome Message
            Center(
              child: Text(
                'Create Account!',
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
            InputFormField(
              hintText: 'Confirm Password',
              controller: _confirmPasswordController,
              fieldIcon: Icon(Icons.lock_outline),
              value: true,
            ),
            SizedBox(height: 20),
            // SignUp Button
            InputButton(
              onPressed: () {
                createUser(context);
              },
              title: 'Sign Up',
            ),
            //Register
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Already have an account?'),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, RoutesNames.login);
                  },
                  child: Text('Login'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
