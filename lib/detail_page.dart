// File: lib/detail_page.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailPage extends StatefulWidget {
  final int pertemuanKe;

  const DetailPage({super.key, required this.pertemuanKe});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  // --- STATE KHUSUS UNTUK CONTOH INTERAKTIF (Pertemuan 6 & 7) ---
  bool _checkCoding = false;
  bool _checkDesain = false;
  bool _checkJaringan = false;

  String? _radioGender;

  @override
  Widget build(BuildContext context) {
    final Map<int, Map<String, dynamic>> materiRPS = {
      1: {
        "tipe": "teori",
        "topik": "Pengantar Android & Setup",
        "deskripsi": "Memahami ekosistem Android dan menyiapkan lingkungan pengembangan.",
        "poinMateri": [
          "Sejarah dan Arsitektur Android",
          "Instalasi Flutter SDK & Android Studio",
          "Struktur Proyek & main.dart",
          "Menjalankan Emulator"
        ],
        "highlight": "Hello World pertama Anda di layar emulator."
      },
      2: {
        "tipe": "teori",
        "topik": "UI Dasar (Widget & Layout)",
        "deskripsi": "Membangun tampilan menggunakan Container, Column, Row, dan Styling.",
        "poinMateri": [
          "Widget Text, Image, Icon",
          "Layouting: Column, Row, Stack",
          "Decoration: Color, Radius, Shadow",
          "Padding, Margin, Alignment"
        ],
        "highlight": "Mendesain Halaman Profil yang rapi dan estetis."
      },
      3: {
        "tipe": "teori",
        "topik": "Navigasi & Intent",
        "deskripsi": "Perpindahan antar layar dan pengiriman data (Passing Data).",
        "poinMateri": [
          "Konsep Navigation Stack",
          "Navigator.push() & pop()",
          "Mengirim Data ke Halaman Baru",
          "Menerima Hasil (Return Data)"
        ],
        "highlight": "Fitur Edit Profil: Kirim data, edit, dan terima hasil perubahan."
      },
      4: {
        "tipe": "contoh",
        "topik": "AlertDialog & SnackBar",
        "deskripsi": "Memberikan feedback interaktif kepada pengguna melalui dialog dan notifikasi.",
        "kodeSnippet": "showDialog(context, builder: (...) => AlertDialog(...))",
        "studiKasus": "Konfirmasi sebelum menyimpan data."
      },
      5: {
        "tipe": "contoh",
        "topik": "ListView Builder",
        "deskripsi": "Menampilkan daftar data dinamis yang efisien dan dapat discroll.",
        "kodeSnippet": "ListView.builder(itemCount: 5, itemBuilder: ...)",
        "studiKasus": "Daftar Jadwal Kuliah atau Daftar Tugas."
      },
      6: {
        "tipe": "contoh",
        "topik": "CheckBox (Pilihan Ganda)",
        "deskripsi": "Input form dimana pengguna bisa memilih lebih dari satu opsi.",
        "kodeSnippet": "Checkbox(value: val, onChanged: (v) => setState(...))",
        "studiKasus": "Form Minat Mahasiswa (Bisa pilih banyak)."
      },
      7: {
        "tipe": "contoh",
        "topik": "RadioButton (Pilihan Tunggal)",
        "deskripsi": "Input form dimana pengguna hanya bisa memilih SATU opsi dari grup.",
        "kodeSnippet": "RadioGroup(child: [RadioListTile(...)])",
        "studiKasus": "Pilihan Jenis Kelamin (L/P)."
      },
    };

    final data = materiRPS[widget.pertemuanKe] ?? {};
    final tipe = data["tipe"] ?? "teori";
    final isTeori = tipe == "teori";

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text("Pertemuan ${widget.pertemuanKe}"),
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
              _buildHeader(isTeori, data["topik"]!),
              const SizedBox(height: 25),
              _buildSectionTitle(isTeori ? "Deskripsi Materi" : "Konsep"),
              const SizedBox(height: 10),
              _buildCard(child: Text(data["deskripsi"]!, style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey.shade700, height: 1.5))),
              const SizedBox(height: 25),

              if (isTeori) ...[
                _buildSectionTitle("Rincian Materi"),
                const SizedBox(height: 10),
                _buildCard(
                  child: Column(
                    children: (data["poinMateri"] as List<dynamic>).map((item) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.check_circle, size: 18, color: Colors.blue),
                            const SizedBox(width: 10),
                            Expanded(child: Text(item.toString(), style: GoogleFonts.poppins(fontSize: 14))),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ] else ...[
                _buildSectionTitle("Contoh Langsung (Live Preview)"),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade900,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.code, color: Colors.blueAccent, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          data["kodeSnippet"]!,
                          style: TextStyle(
                            fontSize: 12, 
                            fontFamily: 'monospace', 
                            color: Colors.greenAccent
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _buildSectionTitle("Coba Interaksi Di Bawah:"),
                const SizedBox(height: 10),
                _buildLiveExample(widget.pertemuanKe),
              ],

              const SizedBox(height: 30),
              _buildSectionTitle(isTeori ? "Capaian Pembelajaran" : "Studi Kasus Nyata"),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isTeori ? Colors.blue.shade50 : Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: isTeori ? Colors.blue.shade200 : Colors.orange.shade200),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      isTeori ? Icons.school : Icons.build,
                      color: isTeori ? Colors.blue.shade700 : Colors.orange.shade700,
                      size: 28,
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        isTeori ? data["highlight"]! : data["studiKasus"]!,
                        style: GoogleFonts.poppins(
                          fontSize: 14, 
                          color: isTeori ? Colors.blue.shade900 : Colors.orange.shade900,
                          height: 1.4,
                          fontWeight: FontWeight.w500
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text("Kembali ke Daftar"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(bool isTeori, String topik) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isTeori ? [Colors.blueAccent, Colors.blue] : [Colors.orangeAccent, Colors.deepOrange],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: (isTeori ? Colors.blue : Colors.orange).withValues(alpha: 0.4),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(isTeori ? Icons.menu_book : Icons.widgets, color: Colors.white, size: 24),
              const SizedBox(width: 10),
              Text(
                isTeori ? "Materi Teori" : "Demo Widget",
                style: GoogleFonts.poppins(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(topik, style: GoogleFonts.poppins(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87));
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: child,
    );
  }

  Widget _buildLiveExample(int pertemuan) {
    switch (pertemuan) {
      case 4:
        return _buildCard(
          child: Column(
            children: [
              Text("Klik tombol untuk melihat Dialog:", style: GoogleFonts.poppins(color: Colors.grey)),
              const SizedBox(height: 15),
              ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text("Konfirmasi"),
                      content: const Text("Apakah Anda yakin ingin menyimpan perubahan ini?"),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Batal")),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(ctx);
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Disimpan!")));
                          },
                          child: const Text("Ya"),
                        ),
                      ],
                    ),
                  );
                },
                icon: const Icon(Icons.warning_amber),
                label: const Text("Coba AlertDialog"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
              ),
            ],
          ),
        );

      case 5:
        return _buildCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Contoh List Data Tugas:", style: GoogleFonts.poppins(color: Colors.grey)),
              const SizedBox(height: 15),
              Container(
                height: 200,
                decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(8)),
                child: ListView.separated(
                  itemCount: 5,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (ctx, i) {
                    return ListTile(
                      leading: CircleAvatar(backgroundColor: Colors.teal.shade100, child: Text("${i+1}")),
                      title: Text("Tugas Pertemuan ${i+1}"),
                      subtitle: const Text("Deadline: Jumat, 23:59"),
                      trailing: const Icon(Icons.check_circle_outline, color: Colors.green),
                    );
                  },
                ),
              ),
            ],
          ),
        );

      case 6:
        return _buildCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Pilih Minat Anda (Bisa Lebih dari 1):", style: GoogleFonts.poppins(color: Colors.grey)),
              CheckboxListTile(
                title: const Text("Mobile Programming"),
                subtitle: const Text("Flutter & Android"),
                value: _checkCoding,
                onChanged: (val) => setState(() => _checkCoding = val!),
                activeColor: Colors.green,
              ),
              CheckboxListTile(
                title: const Text("UI/UX Design"),
                subtitle: const Text("Figma & Prototyping"),
                value: _checkDesain,
                onChanged: (val) => setState(() => _checkDesain = val!),
                activeColor: Colors.pink,
              ),
              CheckboxListTile(
                title: const Text("Network Security"),
                subtitle: const Text("Cisco & Firewall"),
                value: _checkJaringan,
                onChanged: (val) => setState(() => _checkJaringan = val!),
                activeColor: Colors.blue,
              ),
              const Divider(),
              Text(
                "Terpilih: ${[_checkCoding ? "Coding" : "", _checkDesain ? "Design" : "", _checkJaringan ? "Network" : ""].where((e) => e.isNotEmpty).join(", ")}",
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.deepPurple),
              )
            ],
          ),
        );

      case 7:
        return _buildCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Pilih Jenis Kelamin (Hanya Satu):", style: GoogleFonts.poppins(color: Colors.grey)),
              
              // PERBAIKAN: Menggunakan RadioListTile dengan groupValue manual
              // (Cara kompatibel untuk semua versi Flutter)
              RadioListTile<String>(
                title: const Text("Laki-laki"),
                subtitle: const Text("Pria"),
                value: "L",
                groupValue: _radioGender,
                onChanged: (val) => setState(() => _radioGender = val),
                activeColor: Colors.deepPurple,
                contentPadding: EdgeInsets.zero,
              ),
              RadioListTile<String>(
                title: const Text("Perempuan"),
                subtitle: const Text("Wanita"),
                value: "P",
                groupValue: _radioGender,
                onChanged: (val) => setState(() => _radioGender = val),
                activeColor: Colors.deepPurple,
                contentPadding: EdgeInsets.zero,
              ),
              
              const Divider(),
              Text(
                _radioGender == null 
                    ? "Belum ada pilihan" 
                    : "Anda memilih: ${_radioGender == 'L' ? 'Laki-laki' : 'Perempuan'}",
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.deepPurple),
              )
            ],
          ),
        );
        
      default:
        return const SizedBox.shrink();
    }
  }
}