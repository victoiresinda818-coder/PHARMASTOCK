import 'package:flutter/material.dart';
import '../models/produit.dart';
import '../services/api_service.dart';
import '../theme.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final controller = TextEditingController();
  List<Produit> results = [];
  bool loading = false;
  bool searched = false;

  // permet de lancere la recherche
  Future<void> _search(String q) async {
    if (q.isEmpty) return;
    setState(() {
      loading = true;
      searched = true;
    });
    final r = await ApiService.searchProduits(q);
    setState(() {
      results = r;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recherche & Traçabilité')),
      body: Column(
        children: [
          // la barre de recherche
          Container(
            color: AppTheme.primary,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: TextField(
              controller: controller,
              onSubmitted: _search,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Nom du médicament ou numéro de lot...',
                hintStyle: const TextStyle(color: Colors.white54),
                prefixIcon: const Icon(Icons.search, color: Colors.white70),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.send, color: Colors.white),
                  onPressed: () => _search(controller.text),
                ),
                filled: true,
                fillColor: Colors.white.withOpacity(0.15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          // resultats
          Expanded(
            child: loading
                ? const Center(child: CircularProgressIndicator())
                : !searched
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search, size: 70, color: Colors.grey[300]),
                            const SizedBox(height: 12),
                            Text(
                              'Recherchez un médicament\nou un numéro de lot',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey[400], fontSize: 15),
                            ),
                          ],
                        ),
                      )
                    : results.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.search_off, size: 70, color: Colors.grey[300]),
                                const SizedBox(height: 12),
                                const Text('Aucun résultat trouvé',
                                  style: TextStyle(color: Colors.grey, fontSize: 15)),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: results.length,
                            itemBuilder: (_, i) => _buildProduitCard(results[i]),
                          ),
          ),
        ],
      ),
    );
  }

  Widget _buildProduitCard(Produit p) {
    final couleur = getStatutColor(p.statut);
    final tempColor = p.temperature == '2-8°C' ? AppTheme.froid : AppTheme.ambiante;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text('${p.nom} ${p.dosage}',
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: couleur.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(getStatutLabel(p.statut),
                    style: TextStyle(color: couleur, fontSize: 11, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _infoRow(Icons.qr_code, 'Lot', p.numeroLot),
            _infoRow(Icons.location_on, 'Zone', p.zone),
            _infoRow(Icons.inventory, 'Stock', '${p.quantite} unités'),
            // la temperature du medicament
            Row(
              children: [
                Icon(Icons.thermostat, size: 16, color: tempColor),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: tempColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    p.temperature == '2-8°C'
                        ? '🔵 Chaîne du froid 2-8°C'
                        : '⚫ Température ambiante',
                    style: TextStyle(color: tempColor, fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            if (p.datePeremption != null) ...[
              const SizedBox(height: 4),
              _infoRow(Icons.calendar_today, 'Péremption',
                p.datePeremption!.toString().substring(0, 10)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Icon(icon, size: 15, color: Colors.grey),
          const SizedBox(width: 6),
          Text('$label: ', style: const TextStyle(color: Colors.grey, fontSize: 12)),
          Expanded(
            child: Text(value,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }
}