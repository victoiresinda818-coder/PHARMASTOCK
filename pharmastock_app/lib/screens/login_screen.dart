import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String pin = '';
  bool loading = false;
  String? error;

  // quand on appuie sur une touche
  void onKeyPress(String value) {
    if (pin.length < 4) {
      setState(() => pin += value);
      if (pin.length == 4) _login();
    }
  }

  // supprimer le dernier chiffre
  void onDelete() {
    if (pin.isNotEmpty) {
      setState(() => pin = pin.substring(0, pin.length - 1));
    }
  }

  // connexion avec le pin
  Future<void> _login() async {
    setState(() {
      loading = true;
      error = null;
    });
    final result = await ApiService.login(pin);
    setState(() => loading = false);
    if (result != null && mounted) {
      Navigator.pushReplacement(context, MaterialPageRoute(
        builder: (_) => DashboardScreen(utilisateur: result['utilisateur']),
      ));
    } else {
      setState(() {
        error = 'PIN incorrect';
        pin = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A237E), Color(0xFF0288D1)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // logo de l'application
                  Image.asset('assets/pharmastpck_3D.png', width: 100),
                  const SizedBox(height: 16),
                  const Text('PharmaStock',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    )),
                  const SizedBox(height: 8),
                  const Text('Entrez votre PIN',
                    style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 32),
                  // les 4 points  indiquent le pin saisi
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(4, (i) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i < pin.length ? Colors.white : Colors.transparent,
                        border: Border.all(color: Colors.white70, width: 2),
                      ),
                    )),
                  ),
                  if (error != null) ...[
                    const SizedBox(height: 16),
                    Text(error!, style: const TextStyle(color: Colors.red, fontSize: 13)),
                  ],
                  const SizedBox(height: 32),
                  // clavier numerique
                  if (loading)
                    const CircularProgressIndicator(color: Colors.white)
                  else
                    _buildKeypad(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildKeypad() {
    final keys = ['1','2','3','4','5','6','7','8','9','','0','⌫'];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemCount: keys.length,
      itemBuilder: (_, i) {
        final key = keys[i];
        if (key.isEmpty) return const SizedBox();
        return GestureDetector(
          onTap: () => key == '⌫' ? onDelete() : onKeyPress(key),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white30),
            ),
            child: Center(
              child: Text(key,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                )),
            ),
          ),
        );
      },
    );
  }
}