import 'package:flutter/material.dart';

class TipsMakananPage extends StatelessWidget {
  const TipsMakananPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFC4C4C4),

      body: Column(
        children: [
          // ================= HEADER FIXED =================
          Container(
            color: const Color(0xFFFFFFFF),
            padding: const EdgeInsets.fromLTRB(16, 48, 16, 12),
            alignment: Alignment.centerLeft,
            child: IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: const Icon(Icons.arrow_back, color: Color(0xFF000000)),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          // ================= SCROLLABLE CONTENT =================
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                color: const Color(0xFFFFFFFF),
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // TITLE
                    const Center(
                      child: Text(
                        'Tips Memilih Makanan Bergizi',
                        style: TextStyle(
                          color: Color(0xFF000000),
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // GAMBAR
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        'assets/images/tipsmakanan.jpg',
                        width: double.infinity,
                        height: 180,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // ===== 1 =====
                    const Text(
                      '1. Pilih Makanan Segar',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF000000),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Mengonsumsi makanan segar adalah langkah pertama menuju pola makan sehat. '
                      'Buah-buahan, sayuran, daging tanpa lemak, dan ikan segar mengandung lebih '
                      'banyak nutrisi dan lebih sedikit bahan kimia dibandingkan makanan olahan. '
                      'Pilih sayuran berwarna-warni dan buah-buahan untuk mendapatkan beragam '
                      'vitamin dan mineral.',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.6,
                        color: Color(0xBF000000),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ===== 2 =====
                    const Text(
                      '2. Perhatikan Kandungan Gizi',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF000000),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Selalu baca label nutrisi pada kemasan makanan untuk mengetahui kandungan gizi. '
                      'Pilih makanan yang tinggi serat, protein, vitamin, dan mineral, serta rendah '
                      'gula, garam, dan lemak jenuh. Hindari makanan dengan bahan tambahan buatan '
                      'dan pengawet.',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.6,
                        color: Color(0xBF000000),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ===== 3 =====
                    const Text(
                      '3. Konsumsi Karbohidrat Kompleks',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF000000),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Pilih sumber karbohidrat kompleks seperti biji-bijian utuh (gandum, beras merah, '
                      'quinoa), kentang, dan kacang-kacangan. Karbohidrat kompleks lebih lambat '
                      'dicerna oleh tubuh sehingga memberikan energi yang lebih tahan lama dan '
                      'membantu menjaga kadar gula darah tetap stabil.',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.6,
                        color: Color(0xBF000000),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
