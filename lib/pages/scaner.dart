import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class PageScaner extends StatefulWidget {
  const PageScaner({Key? key}) : super(key: key);

  @override
  State<PageScaner> createState() => _PageScanerState();
}

class _PageScanerState extends State<PageScaner> with SingleTickerProviderStateMixin {
  final MobileScannerController cameraController = MobileScannerController();
  bool isScanCompleted = false;
  
  bool isFlashOn = false;
  bool isFrontCamera = false;

  // Animation pour la ligne laser
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    cameraController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _showResultDialog(String codeValue) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60, height: 4,
              decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)),
            ),
            const SizedBox(height: 20),
            const Icon(Icons.check_circle_outline, size: 60, color: Color(0xFF1B5E20)),
            const SizedBox(height: 15),
            const Text("Contrôle Mairie", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            const SizedBox(height: 10),
            const Text("QR Code détecté :", style: TextStyle(color: Colors.grey)),
            Text(codeValue, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1B5E20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  setState(() => isScanCompleted = false);
                },
                child: const Text("TERMINER", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF1B5E20),
        // BOUTON RETOUR BLANC
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Scanner Officiel", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: Icon(isFrontCamera ? Icons.camera_front : Icons.camera_rear, color: Colors.white),
            onPressed: () {
              cameraController.switchCamera();
              setState(() => isFrontCamera = !isFrontCamera);
            },
          ),
          IconButton(
            icon: Icon(isFlashOn ? Icons.flash_on : Icons.flash_off, color: Colors.white),
            onPressed: () {
              cameraController.toggleTorch();
              setState(() => isFlashOn = !isFlashOn);
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: cameraController,
            onDetect: (BarcodeCapture capture) {
              if (!isScanCompleted) {
                final List<Barcode> barcodes = capture.barcodes;
                if (barcodes.isNotEmpty) {
                  setState(() => isScanCompleted = true);
                  final String code = barcodes.first.rawValue ?? "Inconnu";
                  _showResultDialog(code);
                }
              }
            },
          ),
          _buildViseurDesign(),
        ],
      ),
    );
  }

  Widget _buildViseurDesign() {
    return Stack(
      children: [
        // Overlay sombre
        ColorFiltered(
          colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.5), BlendMode.srcOut),
          child: Stack(
            children: [
              Container(color: Colors.black),
              Center(
                child: Container(
                  width: 250, height: 250,
                  decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(20)),
                ),
              ),
            ],
          ),
        ),
        // Cadre et Ligne Laser
        Center(
          child: SizedBox(
            width: 250, height: 250,
            child: Stack(
              children: [
                CustomPaint(size: const Size(250, 250), painter: ScannerPainter()),
                // Ligne laser animée
                AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    return Positioned(
                      top: _animationController.value * 240 + 5,
                      left: 10,
                      right: 10,
                      child: Container(
                        height: 2,
                        decoration: BoxDecoration(
                          color: Colors.greenAccent,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.greenAccent.withOpacity(0.5),
                              blurRadius: 8,
                              spreadRadius: 2,
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        const Positioned(
          bottom: 100,
          left: 0,
          right: 0,
          child: Center(
            child: Text(
              "Alignez le QR Code dans le cadre",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
        )
      ],
    );
  }
}

class ScannerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF4CAF50)
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke;

    final path = Path();
    const double len = 30;

    path.moveTo(0, len); path.lineTo(0, 0); path.lineTo(len, 0);
    path.moveTo(size.width - len, 0); path.lineTo(size.width, 0); path.lineTo(size.width, len);
    path.moveTo(0, size.height - len); path.lineTo(0, size.height); path.lineTo(len, size.height);
    path.moveTo(size.width - len, size.height); path.lineTo(size.width, size.height); path.lineTo(size.width, size.height - len);

    canvas.drawPath(path, paint);
  }
  @override bool shouldRepaint(CustomPainter oldDelegate) => false;
}