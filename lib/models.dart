class Alumni {
  final int id;
  final String nama;
  final String prodi;
  final String kerja;
  final String kota;
  final String area;
  final int angkatan;
  final int lulus;
  final bool verified;
  final bool aktif;
  final double jarak;

  const Alumni({
    required this.id,
    required this.nama,
    required this.prodi,
    required this.kerja,
    required this.kota,
    required this.area,
    required this.angkatan,
    required this.lulus,
    required this.verified,
    required this.aktif,
    required this.jarak,
  });
}

class Lowongan {
  final int id;
  final String judul;
  final String perusahaan;
  final String lokasi;
  final String tag;
  final String status;
  final bool cocok;

  const Lowongan({
    required this.id,
    required this.judul,
    required this.perusahaan,
    required this.lokasi,
    required this.tag,
    required this.status,
    required this.cocok,
  });
}

class Pengumuman {
  final int id;
  final String judul;
  final String isi;
  const Pengumuman({required this.id, required this.judul, required this.isi});
}

class EventSlide {
  final String img;
  final String judul;
  final String tanggal;
  final String lokasi;
  const EventSlide({
    required this.img,
    required this.judul,
    required this.tanggal,
    required this.lokasi,
  });
}

class NotifItem {
  final String tipe;
  final String teks;
  final String waktu;
  const NotifItem({required this.tipe, required this.teks, required this.waktu});
}

class Lamaran {
  final String judul;
  final String perusahaan;
  final String status;
  const Lamaran({
    required this.judul,
    required this.perusahaan,
    required this.status,
  });
}
