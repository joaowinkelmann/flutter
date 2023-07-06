import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/signup_modal.dart';
import 'home_page.dart';
import '../services/database_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:local_auth/local_auth.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final LocalAuthentication _localAuthentication = LocalAuthentication();
  bool _useFingerprint = false;

  @override
  void initState() {
    super.initState();
    _loadSavedCredentials();
    _checkBiometricSupport();
    // _authenticateWithBiometrics();
  }

  Future<void> _loadSavedCredentials() async {
    final prefs = await SharedPreferences.getInstance();

    //Teste fastauth
    prefs.setBool('fast_auth', true);
    //Fim teste

    final storedEmail = prefs.getString('email');
    final storedPassword = prefs.getString('password');
    final fastAuth = prefs.getBool('fast_auth');

    if (storedEmail != null && storedPassword != null) {
      setState(() {
        _emailController.text = storedEmail;
      });
      if (fastAuth!) {
        _authenticateWithBiometrics();
      }
    }
  }

  Future<void> _checkBiometricSupport() async {
    bool canCheckBiometrics = false;
    try {
      canCheckBiometrics = await _localAuthentication.canCheckBiometrics;
    } catch (e) {
      print('Biometric support check failed: $e');
    }

    if (mounted) {
      setState(() {
        _useFingerprint = canCheckBiometrics;
      });
    }
  }

  Future<void> _storeCredentials(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('email', email);
    await prefs.setString('password', password);
  }

  Future<bool> _verifyStoredCredentials(String password) async {
    final prefs = await SharedPreferences.getInstance();
    final storedEmail = prefs.getString('email');
    final storedPassword = prefs.getString('password');

    // Example verification logic:
    return storedEmail != null && storedPassword == password;
  }

  Future<void> _authenticateWithBiometrics() async {
    bool authenticated = false;
    try {
      authenticated = await _localAuthentication.authenticate(
        localizedReason: 'Authenticate to login',
      );
    } catch (e) {
      print('Biometric authentication failed: $e');
    }

    if (authenticated) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('biometricAuthenticated', true);
      final storedEmail = prefs.getString('email');
      final storedPassword = prefs.getString('password');

      if (storedEmail != null && storedPassword != null) {
        Navigator.pushNamed(context, HomePage.routeName);
      }
    } else {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Error'),
            content: const Text('Biometric authentication failed.'),
            actions: <Widget>[
              TextButton(
                child: const Text('OK'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }
  }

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
                final bool userAuthenticated =
                    await db.verifyCredentials(email, password);

                if (userAuthenticated) {
                  await _storeCredentials(email, password);
                  Navigator.pushNamed(context, HomePage.routeName);
                } else {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: const Text('Error'),
                        content: const Text(
                            'Invalid credentials. Please try again.'),
                        actions: <Widget>[
                          TextButton(
                            child: const Text('OK'),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ],
                      );
                    },
                  );
                }
              },
            ),
            const SizedBox(height: 16.0), // Add SizedBox for spacing
            if (_useFingerprint) ...[
              ElevatedButton(
                child: const Text('Login with Fingerprint'),
                onPressed: _authenticateWithBiometrics,
              ),
            ],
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
