import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../bottom_nav.dart';
import '../services/auth_service.dart';
import '../widgets/back_btn.dart';

class QrCodeScreen extends StatefulWidget {
  const QrCodeScreen({super.key});

  @override
  State<QrCodeScreen> createState() => _QrCodeScreenState();
}

class _QrCodeScreenState extends State<QrCodeScreen>
    with WidgetsBindingObserver {
  bool _isScan = true;
  bool _scanned = false;
  String _myCode = '';

  final _ctrl = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
  );

  // ── Change this word to whatever activation codeword you want ─────────────
  static const _tableActivationCode = 'TABLE-ACTIVATE-22BC';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadMyCode();
  }

  Future<void> _loadMyCode() async {
    final code = await AuthService.getUserCode();
    if (mounted) setState(() => _myCode = code);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ctrl.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;
    if (state == AppLifecycleState.resumed && _isScan) {
      _ctrl.start();
    } else if (state == AppLifecycleState.paused) {
      _ctrl.stop();
    }
  }

  void _onDetect(BarcodeCapture capture) {
    if (_scanned) return;
    final code = capture.barcodes.firstOrNull?.rawValue;
    if (code == null) return;

    setState(() => _scanned = true);
    _ctrl.stop();

    final isValid = code.trim() == _tableActivationCode;
    _showResultDialog(isValid);
  }

  void _showResultDialog(bool isValid) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1020),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Icon(
          isValid ? Icons.check_circle : Icons.cancel,
          color: isValid ? const Color(0xFF00C2C8) : const Color(0xFFEF4A4C),
          size: 48,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isValid ? 'Table Activated!' : 'Invalid QR Code',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              isValid
                  ? 'Your session has started.\nEnjoy the game!'
                  : 'This QR code is not recognized.\nPlease use the club\'s activation code.',
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7), fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() => _scanned = false);
              _ctrl.start();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isValid
                  ? const Color(0xFF00C2C8)
                  : const Color(0xFFEF4A4C),
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(
                  horizontal: 40, vertical: 12),
            ),
            child: Text(isValid ? 'Enjoy!' : 'Try Again',
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          SizedBox.expand(
              child: Image.asset('assets/images/qr_bg.png',
                  fit: BoxFit.cover)),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                      child: Row(
                        children: [
                          const BackBtn(),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text('QR Code',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: _isScan ? _buildScanner() : _buildMyQr(),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                      child: Row(
                        children: [
                          Expanded(
                              child: _tabBtn('Scan', _isScan, () {
                            setState(() {
                              _isScan = true;
                              _scanned = false;
                            });
                            _ctrl.start();
                          })),
                          const SizedBox(width: 12),
                          Expanded(
                              child: _tabBtn('My QR Code', !_isScan, () {
                            setState(() => _isScan = false);
                            _ctrl.stop();
                          })),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 3),
    );
  }

  Widget _buildScanner() {
    return Stack(
      alignment: Alignment.center,
      children: [
        MobileScanner(
          controller: _ctrl,
          onDetect: _onDetect,
          errorBuilder: (context, error, child) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.camera_alt_outlined,
                        color: Color(0xFF00C2C8), size: 64),
                    const SizedBox(height: 16),
                    const Text(
                      'Camera access required',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Please allow camera access in Settings to scan QR codes.',
                      style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.65),
                          fontSize: 13),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () => _ctrl.start(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00C2C8),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        Image.asset('assets/images/qr_scan_frame.png',
            width: 220, height: 220),
      ],
    );
  }

  Widget _buildMyQr() {
    if (_myCode.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF00C2C8)),
      );
    }
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00C2C8).withValues(alpha: 0.3),
                  blurRadius: 24,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: QrImageView(
              data: _myCode,
              version: QrVersions.auto,
              size: 200,
              backgroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Show to staff to activate your table',
            style: TextStyle(
                color: Colors.white.withValues(alpha: 0.65), fontSize: 13),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            _myCode,
            style: TextStyle(
                color: const Color(0xFF00C2C8).withValues(alpha: 0.6),
                fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _tabBtn(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: active
              ? const Color(0xFF00C2C8)
              : const Color(0xFF1A1020),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
              color: const Color(0xFF00C2C8).withValues(alpha: 0.5)),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.black : Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
