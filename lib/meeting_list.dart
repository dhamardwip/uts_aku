// File: lib/meeting_list.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'detail_page.dart';

class MeetingList extends StatelessWidget {
  const MeetingList({super.key});

  @override
  Widget build(BuildContext context) {
    // Warna-warna cerah untuk setiap kartu
    final List<Color> colors = [
      Colors.blueAccent,    // P1
      Colors.orangeAccent,  // P2
      Colors.greenAccent,   // P3
      Colors.pinkAccent,    // P4
      Colors.tealAccent,    // P5
      Colors.indigoAccent,  // P6
      Colors.redAccent,     // P7
    ];

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Jadwal Pertemuan",
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "Semester Ganjil 2024 - Mobile Programming",
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: 7, // Hanya 7 pertemuan sebelum UTS
              itemBuilder: (context, index) {
                return _buildMeetingCard(index, colors, context);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMeetingCard(int index, List<Color> colors, BuildContext context) {
    // Data Judul Topik Sesuai RPS
    final List<String> topics = [
      "Pengantar Android & Setup",
      "Membangun UI Dasar",
      "Activity, Intent & Navigasi",
      "Feedback: Toast & Dialog",
      "Menampilkan Data (ListView)",
      "Input Pilihan Ganda (CheckBox)",
      "Input Pilihan Tunggal (Radio)",
    ];

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailPage(pertemuanKe: index + 1),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: colors[index % colors.length].withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.school,
                      color: colors[index % colors.length],
                      size: 24,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Pertemuan Ke-${index + 1}",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        topics[index],
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.grey.shade400,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}