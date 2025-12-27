import 'package:flutter/material.dart';

class ChatDetailPage extends StatelessWidget {
  const ChatDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDFDFDF),

      /// APP BAR
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFFFF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF000000)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'MBG AI',
          style: TextStyle(
            color: Color(0xFF000000),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFFDDD6FF),
              child: Image.asset(
                'assets/images/chatbotlogocrop.png',
                width: 22,
                height: 22,
              ),
            ),
          ),
        ],
      ),

      /// BODY CHAT
      body: Column(
        children: [
          const SizedBox(height: 8),

          /// HARI INI
          const Text(
            'Hari ini',
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),

          const SizedBox(height: 16),

          /// CHAT AREA
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                /// USER MESSAGE
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFCEFD9),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text(
                      'Halo',
                      style: TextStyle(fontSize: 14, color: Color(0xFF000000)),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                /// BOT MESSAGE
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD8EFC2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text(
                      'Hai gimana kabarnya?, ada yang ingin\n'
                      'di tanyakan?',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.4,
                        color: Color(0xFF000000),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// INPUT CHAT
          Container(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            color: const Color(0xFFDFDFDF),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFFFF),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: 'Ketik untuk pesan anda',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                /// SEND BUTTON
                CircleAvatar(
                  radius: 22,
                  backgroundColor: const Color(0xFF4B8B3B),
                  child: IconButton(
                    icon: const Icon(Icons.send, size: 18, color: Colors.white),
                    onPressed: () {
                      // TODO: kirim pesan
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
