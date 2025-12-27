import 'package:flutter/material.dart';
import 'edit_profile_page.dart';

class ProfileSayaPage extends StatelessWidget {
  const ProfileSayaPage({super.key});

  // Pallet warna
  static const Color black = Color(0xFF000000);
  static const Color dark = Color(0xFF1C1C1C);
  static const Color green = Color(0xFF4B8B3B);
  static const Color white = Color(0xFFFFFFFF);
  static const Color bg = Color(0xFFDFDFDF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: dark),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Profil Saya',
          style: TextStyle(color: dark, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 40), // atur tinggi gesernya
        child: Align(
          alignment: Alignment.topCenter,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            decoration: BoxDecoration(
              color: white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Avatar
                Container(
                  width: 72,
                  height: 72,
                  decoration: const BoxDecoration(
                    color: green,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.person, color: white, size: 40),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: _profileItem(title: 'Nama', value: 'Zulfan Hengker'),
                ),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  child: _profileItem(
                    title: 'Email',
                    value: 'zulfanhengker@gmail.com',
                  ),
                ),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  child: _profileItem(
                    title: 'Nomor Telepon',
                    value: '+62 838 4267 4345',
                  ),
                ),

                const SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EditProfilePage(),
                        ),
                      );
                    },
                    child: const Text(
                      'Edit',
                      style: TextStyle(
                        color: white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _profileItem({required String title, required String value}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: black,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: dark.withOpacity(0.75), // 1C1C1C (75%)
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
