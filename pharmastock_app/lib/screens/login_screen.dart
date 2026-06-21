import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../theme.dart';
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

  void onKeyPress(String value) {
    if (pin.length < 4) {
      setState(() => pin += value);
      if (pin.length == 4) _login();
    }
  }

  void onDelete() {
    if (pin.isNotEmpty) setState(() => pin = pin.substring(0, pin.length - 1));
  }

  Future<void> _login() async {
    setState(() { loading = true; error = null; });
    final result = await ApiService.login(pin);
    setState(() => loading = false);
    if (result != null && mounted) {
      Navigator.pushReplacement(context, MaterialPageRoute(
        builder: (_) => DashboardScreen(utilisateur: result['utilisateur']),
      ));
    } else {
      setState(() { error = 'PIN incorrect. Réessayez.'; pin = ''; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppTheme.primary, Color(0xFF283593)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(Icons.local_pharmacy, size: 64, color: Colors.white),
                  ),
                  const SizedBox(height: 24),
                  const Text('PharmaStock', style: TextStyle(
                    color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold,
                  )),
                  const Text('Gestion de Dépôt Pharmaceutique', style: TextStyle(
                    color: Colors.white70, fontSize: 14,
                  )),
                  const SizedBox(height: 48),
                  const Text('Entrez votre PIN', style: TextStyle(
                    color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500,
                  )),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(4, (i) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      width: 18, height: 18,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i < pin.length ? Colors.white : Colors.white30,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    )),
                  ),
                  if (error != null) ...[
                    const SizedBox(height: 16),
                    Text(error!, style: const TextStyle(color: Color(0xFFFF8A80), fontSize: 14)),
                  ],
                  const SizedBox(height: 32),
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
        crossAxisCount: 3, childAspectRatio: 1.5, mainAxisSpacing: 12, crossAxisSpacing: 12,
      ),
      itemCount: keys.length,
      itemBuilder: (_, i) {
        final key = keys[i];
        if (key.isEmpty) return const SizedBox();
        return GestureDetector(
          onTap: () => key == '⌫' ? onDelete() : onKeyPress(key),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white24),
            ),
            child: Center(
              child: Text(key, style: const TextStyle(
                color: Colors.white, fontSize: 24, fontWeight: FontWeight.w600,
              )),
            ),
          ),
        );
      },
    );
  }
}