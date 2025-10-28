import 'package:flutter/material.dart';

class LoginPageAI extends StatefulWidget {
  const LoginPageAI({super.key});

  @override
  State<LoginPageAI> createState() => _LoginPageAIState();
}

class _LoginPageAIState extends State<LoginPageAI> {
  bool _isPressed = false;

  void _onLoginTap() {
    Navigator.of(context).pushReplacementNamed('/dashboard');
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = MediaQuery.of(context).size.width * 0.1;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 24.0,
          ),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 450),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                        height: MediaQuery.of(context).size.height * 0.1),
                    Icon(
                      Icons.shield_moon,
                      size: 100,
                      color: Colors.blue.shade300,
                    ),
                    const SizedBox(height: 40),
                    Text(
                      "Login (AI)",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 24),
                    const TextField(
                      decoration: InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.alternate_email),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const TextField(
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: Icon(Icons.key),
                      ),
                      obscureText: true,
                    ),
                    const SizedBox(height: 32),
                    TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 1.0, end: _isPressed ? 0.95 : 1.0),
                      duration: const Duration(milliseconds: 150),
                      builder: (context, scale, child) {
                        return Transform.scale(
                          scale: scale,
                          child: child,
                        );
                      },
                      child: GestureDetector(
                        onTapDown: (_) => setState(() => _isPressed = true),
                        onTapUp: (_) {
                          setState(() => _isPressed = false);
                          _onLoginTap();
                        },
                        onTapCancel: () => setState(() => _isPressed = false),
                        child: Material(
                          color: Colors.blue.shade600,
                          borderRadius: BorderRadius.circular(12),
                          elevation: 8.0,
                          shadowColor: Colors.blue.shade800.withOpacity(0.5),
                          child: const SizedBox(
                            height: 50,
                            child: Center(
                              child: Text(
                                'Login',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                        height: MediaQuery.of(context).size.height * 0.1),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
