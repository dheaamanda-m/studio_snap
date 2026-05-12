import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FormPemesananScreen extends StatelessWidget {
  final Map<String, dynamic> paket;

  FormPemesananScreen({super.key, required this.paket});

  final formKey = GlobalKey<FormState>();

  final formData = <String, dynamic>{};

  Widget buildNamaField() {
    return TextFormField(
      decoration: const InputDecoration(
        labelText: 'Nama Lengkap',
        prefixIcon: Icon(Icons.person_outline_rounded),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Nama lengkap wajib diisi';
        }
        return null;
      },
      onChanged: (value) {
        formData['nama'] = value;
      },
    );
  }

  Widget buildWhatsappField() {
    return TextFormField(
      keyboardType: TextInputType.phone,
      decoration: const InputDecoration(
        labelText: 'Nomor WhatsApp',
        prefixIcon: Icon(Icons.phone_outlined),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Nomor WhatsApp wajib diisi';
        }

        if (value.length < 10) {
          return 'Nomor WhatsApp minimal 10 angka';
        }

        return null;
      },
      onChanged: (value) {
        formData['whatsapp'] = value;
      },
    );
  }

  Widget buildTanggalField() {
    return TextFormField(
      decoration: const InputDecoration(
        labelText: 'Tanggal Booking',
        prefixIcon: Icon(Icons.calendar_month_outlined),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Tanggal booking wajib diisi';
        }
        return null;
      },
      onChanged: (value) {
        formData['tanggal'] = value;
      },
    );
  }

  Widget buildJamField() {
    return TextFormField(
      decoration: const InputDecoration(
        labelText: 'Jam Booking',
        prefixIcon: Icon(Icons.access_time_rounded),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Jam booking wajib diisi';
        }
        return null;
      },
      onChanged: (value) {
        formData['jam'] = value;
      },
    );
  }

  Widget buildCatatanField() {
    return TextFormField(
      maxLines: 4,
      decoration: const InputDecoration(
        labelText: 'Catatan Tambahan',
        alignLabelWithHint: true,
      ),
      onChanged: (value) {
        formData['catatan'] = value;
      },
    );
  }

  Widget buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF8B6F47),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        onPressed: () {
          var isValid = formKey.currentState!.validate();

          if (isValid) {
            Get.snackbar(
              'Pemesanan Berhasil',
              'Nama: ${formData['nama']}\n'
                  'WhatsApp: ${formData['whatsapp']}\n'
                  'Paket: ${paket['namaPaket']}\n'
                  'Tanggal: ${formData['tanggal']}\n'
                  'Jam: ${formData['jam']}\n'
                  'Catatan: ${formData['catatan'] ?? '-'}',
              backgroundColor: const Color(0xFF8B6F47),
              colorText: Colors.white,
              snackPosition: SnackPosition.BOTTOM,
              margin: const EdgeInsets.all(16),
              borderRadius: 16,
              duration: const Duration(seconds: 4),
            );
          }
        },
        child: const Text(
          'Konfirmasi Pemesanan',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }

  Widget buildKartuPaket() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE6DED3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.asset(
              paket['gambar'],
              width: 92,
              height: 92,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  paket['namaPaket'],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF211C18),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  paket['harga'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF8B6F47),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${paket['durasi']} • ${paket['jumlahFoto']}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF7A716A),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildFormContent() {
    return Form(
      key: formKey,
      child: Column(
        children: [
          buildKartuPaket(),
          const SizedBox(height: 26),
          buildNamaField(),
          const SizedBox(height: 18),
          buildWhatsappField(),
          const SizedBox(height: 18),
          buildTanggalField(),
          const SizedBox(height: 18),
          buildJamField(),
          const SizedBox(height: 18),
          buildCatatanField(),
          const SizedBox(height: 30),
          buildSubmitButton(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F5F0),
        elevation: 0,
        foregroundColor: const Color(0xFF211C18),
        title: const Text(
          'Form Pemesanan',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: buildFormContent(),
        ),
      ),
    );
  }
}
