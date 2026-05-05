// File: lib/edit_profile_page.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EditProfilePage extends StatefulWidget {
  // Menerima data awal agar form tidak kosong
  final String initialNama;
  final String initialNim;
  final String initialKelas;
  final String initialJurusan;
  final String initialEmail;

  const EditProfilePage({
    super.key,
    required this.initialNama,
    required this.initialNim,
    required this.initialKelas,
    required this.initialJurusan,
    required this.initialEmail,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  // Controller untuk menampung teks input
  late TextEditingController _namaController;
  late TextEditingController _nimController;
  late TextEditingController _kelasController;
  late TextEditingController _jurusanController;
  late TextEditingController _emailController;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // Isi controller dengan data awal yang diterima
    _namaController = TextEditingController(text: widget.initialNama);
    _nimController = TextEditingController(text: widget.initialNim);
    _kelasController = TextEditingController(text: widget.initialKelas);
    _jurusanController = TextEditingController(text: widget.initialJurusan);
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    // Bersihkan memori saat halaman ditutup
    _namaController.dispose();
    _nimController.dispose();
    _kelasController.dispose();
    _jurusanController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Edit Data Diri"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          // Tombol Simpan di pojok kanan atas
          IconButton(
            icon: const Icon(Icons.save_alt),
            onPressed: _saveData,
            tooltip: "Simpan Perubahan",
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Kartu
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.deepPurple, Colors.indigoAccent],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Icon(Icons.edit_calendar, color: Colors.white, size: 40),
                    const SizedBox(height: 10),
                    Text(
                      "Perbarui Informasi Anda",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Pastikan data yang diisi sudah benar",
                      style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 30),

              // Form Input
              _buildTextField(
                controller: _namaController,
                label: "Nama Lengkap",
                icon: Icons.person,
                validator: (val) => val!.isEmpty ? "Nama tidak boleh kosong" : null,
              ),
              const SizedBox(height: 15),
              _buildTextField(
                controller: _nimController,
                label: "NIM",
                icon: Icons.badge,
                isNumeric: true,
                validator: (val) => val!.length < 5 ? "NIM tidak valid" : null,
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _kelasController,
                      label: "Kelas",
                      icon: Icons.groups,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: _buildTextField(
                      controller: _jurusanController,
                      label: "Jurusan",
                      icon: Icons.school,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              _buildTextField(
                controller: _emailController,
                label: "Email Mahasiswa",
                icon: Icons.email,
                isEmail: true,
              ),

              const SizedBox(height: 40),

              // Tombol Simpan Besar di Bawah
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: _saveData,
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text("SIMPAN PERUBAHAN", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Helper untuk TextField agar kode rapi
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isNumeric = false,
    bool isEmail = false,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumeric ? TextInputType.number : (isEmail ? TextInputType.emailAddress : TextInputType.text),
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.deepPurple),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.deepPurple, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  void _saveData() {
    if (_formKey.currentState!.validate()) {
      // Kirim data kembali ke halaman sebelumnya
      Navigator.pop(context, {
        'nama': _namaController.text,
        'nim': _nimController.text,
        'kelas': _kelasController.text,
        'jurusan': _jurusanController.text,
        'email': _emailController.text,
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Mohon lengkapi data dengan benar!"), backgroundColor: Colors.red),
      );
    }
  }
}