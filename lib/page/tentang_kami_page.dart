import 'package:flutter/material.dart';

class TentangKamiPage extends StatelessWidget {
  const TentangKamiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFFFF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF000000)),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Tentang Kami',
          style: TextStyle(
            color: Color(0xFF000000),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // PENTING
            children: [
              const SizedBox(height: 5),

              /// LOGO (TETAP TENGAH)
              Center(
                child: Image.asset(
                  'assets/images/mbegelogo.png',
                  width: 190,
                  height: 190,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 10),

              /// DESKRIPSI (RATA KIRI)
              const Text(
                'Aplikasi MBG (Makanan Bergizi) merupakan platform informasi yang dirancang '
                'untuk membantu produsen, siswa, dan guru dalam memahami pentingnya gizi '
                'seimbang di lingkungan sekolah. Melalui aplikasi ini, pengguna dapat '
                'mengetahui kandungan gizi pada setiap menu kantin, mendapatkan tips makan '
                'sehat, serta mengakses berbagai informasi terbaru seputar program MBG di '
                'sekolah.',
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: Color(0xBF000000), // hitam 75%
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
