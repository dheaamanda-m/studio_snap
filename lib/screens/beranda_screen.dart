import 'package:flutter/material.dart';
import 'detail_paket_screen.dart';

class BerandaScreen extends StatelessWidget {
  const BerandaScreen({super.key});

  static final List<Map<String, dynamic>> daftarPaketFoto = [
    {
      'namaPaket': 'Foto Wisuda',
      'harga': 'Rp250.000',
      'durasi': '45 menit',
      'jumlahFoto': '10 foto edit',
      'gambar': 'assets/images/foto_wisuda.jpg',
      'deskripsi':
          'Paket foto wisuda untuk mengabadikan momen kelulusan dengan hasil yang profesional dan berkesan.',
      'fasilitas': ['Studio indoor', '1 background', '1 outfit', 'Soft file'],
    },
    {
      'namaPaket': 'Foto Couple',
      'harga': 'Rp300.000',
      'durasi': '60 menit',
      'jumlahFoto': '15 foto edit',
      'gambar': 'assets/images/foto_couple.jpg',
      'deskripsi':
          'Paket foto bersama pasangan dengan konsep hangat, romantis, dan natural.',
      'fasilitas': ['Studio indoor', '2 background', '2 outfit', 'Soft file'],
    },
    {
      'namaPaket': 'Foto Keluarga',
      'harga': 'Rp400.000',
      'durasi': '75 menit',
      'jumlahFoto': '20 foto edit',
      'gambar': 'assets/images/foto_keluarga.jpg',
      'deskripsi':
          'Paket foto keluarga untuk menciptakan kenangan bersama orang tercinta.',
      'fasilitas': ['Studio indoor', '2 background', '3 outfit', 'Soft file'],
    },
    {
      'namaPaket': 'Foto Produk',
      'harga': 'Rp200.000',
      'durasi': '30 menit',
      'jumlahFoto': '8 foto edit',
      'gambar': 'assets/images/foto_produk.jpg',
      'deskripsi':
          'Paket foto produk untuk kebutuhan katalog, media sosial, dan promosi bisnis.',
      'fasilitas': [
        'Mini studio',
        'Properti produk',
        '1 background',
        'Soft file',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _HeaderBeranda(),
              const SizedBox(height: 24),
              const _KolomPencarian(),
              const SizedBox(height: 26),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Paket Foto',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF211C18),
                    ),
                  ),
                  Text(
                    'Lihat Semua',
                    style: TextStyle(
                      color: Color(0xFF8B6F47),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Expanded(
                child: ListView.builder(
                  itemCount: daftarPaketFoto.length,
                  itemBuilder: (context, index) {
                    final paket = daftarPaketFoto[index];

                    return _KartuPaketFoto(
                      paket: paket,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                DetailPaketScreen(paket: paket),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderBeranda extends StatelessWidget {
  const _HeaderBeranda();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Studio Foto',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: Color(0xFF211C18),
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Pilih paket foto terbaik untukmu',
              style: TextStyle(fontSize: 14, color: Color(0xFF7A716A)),
            ),
          ],
        ),
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE6DED3)),
          ),
          child: const Icon(
            Icons.notifications_none_rounded,
            color: Color(0xFF211C18),
          ),
        ),
      ],
    );
  }
}

class _KolomPencarian extends StatelessWidget {
  const _KolomPencarian();

  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: true,
      decoration: InputDecoration(
        hintText: 'Cari paket foto...',
        hintStyle: const TextStyle(color: Color(0xFF9B938C)),
        prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF8B6F47)),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Color(0xFFE6DED3)),
        ),
      ),
    );
  }
}

class _KartuPaketFoto extends StatelessWidget {
  final Map<String, dynamic> paket;
  final VoidCallback onTap;

  const _KartuPaketFoto({required this.paket, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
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
                  width: 96,
                  height: 96,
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
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF211C18),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      paket['harga'],
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF8B6F47),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(
                          Icons.schedule_rounded,
                          size: 16,
                          color: Color(0xFF7A716A),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          paket['durasi'],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF7A716A),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Icon(
                          Icons.image_outlined,
                          size: 16,
                          color: Color(0xFF7A716A),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          paket['jumlahFoto'],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF7A716A),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: Color(0xFFF3E7D8),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_forward_rounded,
                  color: Color(0xFF8B6F47),
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
