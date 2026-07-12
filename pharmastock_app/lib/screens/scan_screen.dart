import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../models/produit.dart';
import '../services/api_service.dart';
import '../theme.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  MobileScannerController cameraController = MobileScannerController();
  bool scanned = false;
  bool loading = false;
  Produit? produit;
  String? errorMsg;

  // quand un code-barres est detecte
  void _onDetect(BarcodeCapture capture) async {
    if (scanned) return;
    final barcode = capture.barcodes.first;
    if (barcode.rawValue == null) return;
    setState(() {
      scanned = true;
      loading = true;
      errorMsg = null;
    });
    cameraController.stop();
    final result = await ApiService.scanProduit(barcode.rawValue!);
    setState(() {
      produit = result;
      loading = false;
      if (result == null) errorMsg = 'Produit non trouvé.\nLot: ${barcode.rawValue}';
    });
  }

  // reinitialiser pour scanner un autre produit
  void _reset() {
    setState(() {
      scanned = false;
      produit = null;
      errorMsg = null;
    });
    cameraController.start();
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scanner un Produit'),
        actions: [
          IconButton(
            icon: const Icon(Icons.flash_on),
            onPressed: () => cameraController.toggleTorch(),
          ),
        ],
      ),
      body: Column(
        children: [
          // zone camera
          Expanded(
            flex: scanned ? 1 : 2,
            child: Stack(
              children: [
                MobileScanner(controller: cameraController, onDetect: _onDetect),
                if (!scanned)
                  Center(
                    child: Container(
                      width: 240,
                      height: 240,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white, width: 3),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Text(
                          'Pointez sur le code-barres',
                          style: TextStyle(color: Colors.white, fontSize: 14),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          // zone resultat
          Expanded(
            flex: scanned ? 2 : 1,
            child: Container(
              color: AppTheme.background,
              child: loading
                  ? const Center(child: CircularProgressIndicator())
                  : produit != null
                      ? _buildResultat(produit!)
                      : errorMsg != null
                          ? _buildErreur()
                          : const Center(
                              child: Text(
                                'Scannez un code-barres\npour identifier le produit',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.grey),
                              ),
                            ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultat(Produit p) {
    final couleur = getStatutColor(p.statut);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Icon(Icons.check_circle, color: couleur, size: 44),
                  const SizedBox(height: 10),
                  Text('${p.nom} ${p.dosage}',
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center),
                  const SizedBox(height: 14),
                  _row('Numéro de lot', p.numeroLot),
                  _row('Zone', p.zone),
                  _row('Stock', '${p.quantite} unités'),
                  _row('Température', p.temperature == '2-8°C' ? '🔵 Chaîne du froid 2-8°C' : '⚫ Ambiante'),
                  if (p.datePeremption != null)
                    _row('Péremption', p.datePeremption!.toString().substring(0, 10)),
                  const SizedBox(height: 10),
                  // statut du produit
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: couleur.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(getStatutLabel(p.statut),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: couleur,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      )),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.qr_code_scanner),
              label: const Text('Scanner un autre produit'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErreur() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: AppTheme.danger, size: 56),
            const SizedBox(height: 14),
            Text(errorMsg!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppTheme.danger, fontSize: 14)),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.refresh),
              label: const Text('Réessayer'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    );
  }
}