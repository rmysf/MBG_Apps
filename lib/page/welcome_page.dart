import 'package:flutter/material.dart';
import 'login_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  // 🔧 ATUR POSISI KONTEN (minus = ke atas)
  static const double contentOffsetY = -80;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF3B0),
      body: Stack(
        children: [
          // ===== KONTEN UTAMA =====
          Center(
            child: Transform.translate(
              offset: const Offset(0, contentOffsetY),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // LOGO
                  Image.asset('assets/images/mbegelogo.png', height: 240),

                  const SizedBox(height: 12),

                  // JUDUL
                  const Text(
                    'Selamat Datang di FOR MBG',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF4E7C33),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // DESKRIPSI
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      'Platform digital untuk memantau dan mendukung program Makan Bergizi Gratis.\n'
                      'Mari bersama wujudkan generasi sehat dan kuat!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Color(0xFF6B8E23),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ===== LENGKUNGAN BAWAH =====
          Positioned(
            bottom: -350,
            left: -100,
            right: -100,
            child: Container(
              height: 500,
              decoration: const BoxDecoration(
                color: Color(0xFFF9B44A),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // ===== BUTTON =====
          Positioned(
            bottom: 115,
            left: 0,
            right: 0,
            child: Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: () {
                  // ✅ BENAR: pindah ke Login tanpa bisa balik ke Welcome
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                  );
                },
                child: const Text(
                  'Mulai  →',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
