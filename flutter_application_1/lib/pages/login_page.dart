import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/signup_modal.dart';
import 'home_page.dart';
import '../services/database_handler.dart';

class LoginPage extends StatefulWidget {
  LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Username',
              ),
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
              ),
            ),
            const SizedBox(height: 24.0),
            ElevatedButton(
              child: const Text('Login'),
              onPressed: () async {
                final email = _emailController.text;
                final password = _passwordController.text;
                final db = await DatabaseHandler.createInstance();
                await db.verifyCredentials(email, password).then((value) => Navigator.pushNamed(context, HomePage.routeName));
              },
            ),
            const SizedBox(height: 16.0), // Add SizedBox for spacing
            TextButton(
              child: const Text(
                'Not registered? Register now!',
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onPressed: () {
                _showRegistrationModal(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showRegistrationModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const SignupModal();
      },
    );
  }
}
