import 'package:flutter/material.dart';
import '../models/produit.dart';
import '../models/mouvement.dart';
import '../services/api_service.dart';
import '../theme.dart';
import 'search_screen.dart';
import 'scan_screen.dart';

class DashboardScreen extends StatefulWidget {
  final Map<String, dynamic> utilisateur;
  const DashboardScreen({super.key, required this.utilisateur});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<Produit> produits = [];
  List<Mouvement> mouvements = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final p = await ApiService.getProduits();
    final m = await ApiService.getMouvements();
    setState(() { produits = p; mouvements = m; loading = false; });
  }

  int get conformes => produits.where((p) => p.statut == 'conforme').length;
  int get alertes => produits.where((p) => p.statut == 'perime_bientot').length;
  int get critiques => produits.where((p) => p.statut == 'perime' || p.statut == 'rupture').length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('PharmaStock'),
            Text('Bonjour, ${widget.utilisateur['prenom']} ${widget.utilisateur['nom']}',
              style: const TextStyle(fontSize: 12, color: Colors.white70)),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _loadData),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadData,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildStatsRow(),
                    const SizedBox(height: 24),
                    _buildActionsRapides(),
                    const SizedBox(height: 24),
                    _buildAlertes(),
                    const SizedBox(height: 24),
                    _buildDerniersMovements(),
                  ],
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ScanScreen())),
        backgroundColor: AppTheme.primary,
        icon: const Icon(Icons.qr_code_scanner, color: Colors.white),
        label: const Text('Scanner', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        _statCard('Conformes', conformes.toString(), AppTheme.success, Icons.check_circle),
        const SizedBox(width: 12),
        _statCard('Alertes', alertes.toString(), AppTheme.warning, Icons.warning),
        const SizedBox(width: 12),
        _statCard('Critiques', critiques.toString(), AppTheme.danger, Icons.dangerous),
      ],
    );
  }

  Widget _statCard(String label, String value, Color color, IconData icon) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 8),
              Text(value, style: TextStyle(
                fontSize: 28, fontWeight: FontWeight.bold, color: color,
              )),
              Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey),
                textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionsRapides() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Actions Rapides', style: TextStyle(
          fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary,
        )),
        const SizedBox(height: 12),
        Row(
          children: [
            _actionBtn('Rechercher', Icons.search, AppTheme.secondary, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen()));
            }),
            const SizedBox(width: 12),
            _actionBtn('Scanner', Icons.qr_code_scanner, AppTheme.primary, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ScanScreen()));
            }),
          ],
        ),
      ],
    );
  }

  Widget _actionBtn(String label, IconData icon, Color color, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: 28),
              const SizedBox(width: 12),
              Text(label, style: const TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600,
              )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAlertes() {
    final alertesProduits = produits.where((p) =>
      p.statut == 'perime_bientot' || p.statut == 'perime' || p.statut == 'rupture').toList();
    if (alertesProduits.isEmpty) return const SizedBox();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('⚠️ Alertes Actives', style: TextStyle(
          fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary,
        )),
        const SizedBox(height: 12),
        ...alertesProduits.map((p) => Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: getStatutColor(p.statut).withOpacity(0.15),
              child: Icon(Icons.medication, color: getStatutColor(p.statut)),
            ),
            title: Text('${p.nom} ${p.dosage}', style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text('Lot: ${p.numeroLot} • ${p.zone}'),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: getStatutColor(p.statut).withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(getStatutLabel(p.statut),
                style: TextStyle(color: getStatutColor(p.statut), fontSize: 11, fontWeight: FontWeight.w600)),
            ),
          ),
        )),
      ],
    );
  }

  Widget _buildDerniersMovements() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Derniers Mouvements', style: TextStyle(
          fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary,
        )),
        const SizedBox(height: 12),
        ...mouvements.take(5).map((m) => Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: AppTheme.primary.withOpacity(0.1),
              child: Icon(_getMvtIcon(m.type), color: AppTheme.primary, size: 20),
            ),
            title: Text(m.produitNom, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            subtitle: Text('${m.agentNom} • ${m.type.toUpperCase()} • ${m.dateMouvement}',
              style: const TextStyle(fontSize: 11)),
          ),
        )),
      ],
    );
  }

  IconData _getMvtIcon(String type) {
    switch (type) {
      case 'reception': return Icons.input;
      case 'sortie': return Icons.output;
      case 'alerte': return Icons.warning;
      default: return Icons.swap_horiz;
    }
  }
}