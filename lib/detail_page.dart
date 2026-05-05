// File: lib/detail_page.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailPage extends StatelessWidget {
  final int pertemuanKe;

  // Konstruktor untuk menerima data dari halaman sebelumnya
  const DetailPage({super.key, required this.pertemuanKe});

  @override
  Widget build(BuildContext context) {
    // Data dummy materi (bisa kamu ubah sesuai silabus)
    final List<Map<String, String>> materi = [
      {"judul": "Pengenalan Flutter", "desc": "Instalasi SDK, Struktur Proyek, Hello World."},
      {"judul": "Widget Dasar", "desc": "Text, Container, Column, Row, Image."},
      {"judul": "Layout & Styling", "desc": "Padding, Margin, Decoration, Custom UI."},
      {"judul": "List & Scroll", "desc": "ListView, GridView, SingleChildScrollView."},
      {"judul": "Navigation", "desc": "Router, Push, Pop, Bottom Navigation Bar."},
      {"judul": "State Management", "desc": "setState, Provider, Lifecycle State."},
      {"judul": "API & JSON", "desc": "HTTP Request, Parsing JSON, Async/Await."},
    ];

    // Ambil data berdasarkan index (dikurangi 1 karena list mulai dari 0)
    final dataMateri = materi[pertemuanKe - 1];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text("Materi Pertemuan $pertemuanKe"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Kartu Judul Besar
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.deepPurple, Colors.indigoAccent],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.withValues(alpha: 0.4),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Topik Utama",
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      dataMateri["judul"]!,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 30),
              
              Text(
                "Rincian Materi",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 15),

              // Kartu Deskripsi
              Container(
                padding: const EdgeInsets.all(20),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.bookmark, color: Colors.deepPurple, size: 20),
                        const SizedBox(width: 10),
                        Text(
                          "Deskripsi",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      dataMateri["desc"]!,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              
              // Tombol Kembali yang Cantik
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context); // Kembali ke halaman sebelumnya
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text("Kembali ke Daftar"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}