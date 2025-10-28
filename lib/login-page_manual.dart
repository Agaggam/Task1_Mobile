import 'package:flutter/material.dart';

class LoginPageManual extends StatefulWidget {
  const LoginPageManual({super.key});

  @override
  State<LoginPageManual> createState() => _LoginPageManualState();
}

class _LoginPageManualState extends State<LoginPageManual>
    with SingleTickerProviderStateMixin {
  late AnimationController controllerAnimasi;
  late Animation<double> animasiSkala;

  @override
  void initState() {
    super.initState();
    controllerAnimasi = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    animasiSkala =
        Tween<double>(begin: 1.0, end: 0.95).animate(controllerAnimasi);
  }

  @override
  void dispose() {
    controllerAnimasi.dispose();
    super.dispose();
  }

  void pasLoginDitekan() {
    Navigator.of(context).pushReplacementNamed('/dashboard');
  }

  void pasMulaiTekan(TapDownDetails details) {
    controllerAnimasi.forward();
  }

  void pasSelesaiTekan(TapUpDetails details) {
    controllerAnimasi.reverse();
    pasLoginDitekan();
  }

  void pasGaJadiTekan() {
    controllerAnimasi.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const FlutterLogo(size: 100, style: FlutterLogoStyle.markOnly),
                  const SizedBox(height: 40),
                  Text(
                    "Login (Manual Santai)",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 24),
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Username',
                      prefixIcon: Icon(Icons.person),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: Icon(Icons.lock),
                    ),
                    obscureText: true,
                  ),
                  const SizedBox(height: 32),
                  GestureDetector(
                    onTapDown: pasMulaiTekan,
                    onTapUp: pasSelesaiTekan,
                    onTapCancel: pasGaJadiTekan,
                    child: ScaleTransition(
                      scale: animasiSkala,
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.blue.shade600,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.shade800.withOpacity(0.5),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Center(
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
