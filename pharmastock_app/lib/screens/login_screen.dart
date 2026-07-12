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

  // lorsqu'on appuie sur une touche
  void onKeyPress(String value) {
    if (pin.length < 4) {
      setState(() => pin += value);
      if (pin.length == 4) _login();
    }
  }

  // permet de supprimer le dernier chiffre
  void onDelete() {
    if (pin.isNotEmpty) {
      setState(() => pin = pin.substring(0, pin.length - 1));
    }
  }

  // permet de se connecter avec le pin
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
            colors: [Color.fromARGB(255, 20, 32, 165), Color.fromARGB(255, 15, 153, 227)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 16),
                // LE logo de PHARMASTOCK
                Image.asset('assets/pharmastpck_3D.png', width: 90, fit: BoxFit.contain),
                const SizedBox(height: 12),
                const Text('PharmaStock',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  )),
                const SizedBox(height: 6),
                const Text('Entrez votre PIN',
                  style: TextStyle(color: Colors.white70, fontSize: 14)),
                const SizedBox(height: 20),
                // les 4 points indiquent le pin saisi
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(4, (i) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i < pin.length ? Colors.white : Colors.transparent,
                      border: Border.all(color: const Color.fromARGB(179, 255, 255, 255), width: 2),
                    ),
                  )),
                ),
                if (error != null) ...[
                  const SizedBox(height: 12),
                  Text(error!, style: const TextStyle(color: Color.fromARGB(243, 193, 16, 16), fontSize: 15)),
                ],
                const SizedBox(height: 20),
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
    );
  }

  Widget _buildKeypad() {
    final keys = ['1','2','3','4','5','6','7','8','9','','0','⌫'];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 3.0,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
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
              border: Border.all(color: const Color.fromARGB(179, 255, 255, 255)),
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