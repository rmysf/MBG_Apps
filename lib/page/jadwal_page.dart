import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

class JadwalPage extends StatefulWidget {
  const JadwalPage({super.key});

  @override
  State<JadwalPage> createState() => _JadwalMenuPageState();
}

class _JadwalMenuPageState extends State<JadwalPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDFDFDF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            children: [
              const SizedBox(height: 12),

              // ================= JUDUL (IKUT SCROLL) =================
              const Text(
                'Jadwal Menu MBG',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF222B45),
                ),
              ),

              const SizedBox(height: 16),

              // ================= KALENDER =================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TableCalendar(
                  locale: 'id_ID',
                  focusedDay: _focusedDay,
                  firstDay: DateTime(2020),
                  lastDay: DateTime(2030),
                  calendarFormat: CalendarFormat.month,
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),

                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },

                  // ================= HEADER =================
                  headerStyle: HeaderStyle(
                    titleTextFormatter: (date, locale) =>
                        DateFormat.yMMMM(locale).format(date),
                    titleCentered: true,
                    formatButtonVisible: false,
                    leftChevronIcon: const Icon(
                      Icons.chevron_left,
                      color: Color(0xFF222B45),
                    ),
                    rightChevronIcon: const Icon(
                      Icons.chevron_right,
                      color: Color(0xFF222B45),
                    ),
                    titleTextStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF222B45),
                    ),
                  ),

                  // ================= HARI =================
                  daysOfWeekStyle: const DaysOfWeekStyle(
                    weekdayStyle: TextStyle(
                      color: Color(0xFF8F9BB3),
                      fontSize: 13,
                    ),
                    weekendStyle: TextStyle(
                      color: Color(0xFFF36C6C),
                      fontSize: 13,
                    ),
                  ),

                  // ================= TANGGAL =================
                  calendarStyle: CalendarStyle(
                    todayDecoration: BoxDecoration(
                      color: const Color(0xFFCED3DE),
                      shape: BoxShape.circle,
                    ),
                    selectedDecoration: const BoxDecoration(
                      color: Color(0xFF4B8B3B),
                      shape: BoxShape.circle,
                    ),
                    selectedTextStyle: const TextStyle(color: Colors.white),
                    weekendTextStyle: const TextStyle(color: Color(0xFFF36C6C)),
                    defaultTextStyle: const TextStyle(color: Color(0xFF222B45)),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ================= CARD MENU =================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // IMAGE
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(18),
                        ),
                        child: Image.asset(
                          'assets/images/menu1.jpg',
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Detail :',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1C1C1C),
                              ),
                            ),
                            const SizedBox(height: 10),

                            _row('Nasi Putih', '160g'),
                            _row('Ayam Goreng', '230g'),
                            _row('Tahu', '130g'),
                            _row('Sayur Bening', '220g'),
                            _row('Susu Putih', '100ml'),
                            _row('Jeruk Manis', '300g'),

                            const SizedBox(height: 12),
                            const Divider(color: Color(0xFFCED3DE)),

                            // ================= ICON KOMENTAR =================
                            const Icon(
                              Icons.mode_comment_outlined,
                              size: 22,
                              color: Color(0xFF1C1C1C),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String name, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name,
              style: const TextStyle(fontSize: 13, color: Color(0xFF1C1C1C))),
          Text(value,
              style: const TextStyle(fontSize: 13, color: Color(0xFF1C1C1C))),
        ],
      ),
    );
  }
}
