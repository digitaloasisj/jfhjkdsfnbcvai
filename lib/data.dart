import 'models.dart';

const jurusanList = [
  'Teknik Informatika',
  'Teknik Mesin',
  'Akuntansi',
  'Administrasi Niaga',
  'Teknik Elektro',
  'Teknik Sipil',
];

const kotaList = ['Bandung', 'Jakarta', 'Bekasi', 'Surabaya', 'Cimahi', 'Bogor'];

const myLocationKota = 'Bandung';
const myLocationArea = 'Gegerkalong';
const radiusOpts = [1, 5, 10, 25];

// Profil pengguna aktif (ME)
const meNama = 'Rizky Pratama';
const meProdi = 'Teknik Informatika';
const meAngkatan = 2018;
const meLulus = 2022;
const meKerja = 'Software Engineer @ Tokopedia';
const meKelengkapan = 85;
const meNomor = '2022-TI-0142';

const alumniList = <Alumni>[
  Alumni(id: 1, nama: 'Rizky Pratama', prodi: 'Teknik Informatika', kerja: 'Software Engineer @ Tokopedia', kota: 'Jakarta', area: 'Gegerkalong', angkatan: 2018, lulus: 2022, verified: true, aktif: true, jarak: 0.0),
  Alumni(id: 2, nama: 'Siti Nurhaliza', prodi: 'Akuntansi', kerja: 'Tax Consultant @ KPMG', kota: 'Bandung', area: 'Sukasari', angkatan: 2017, lulus: 2021, verified: true, aktif: true, jarak: 1.1),
  Alumni(id: 3, nama: 'Bagus Setiawan', prodi: 'Teknik Mesin', kerja: 'Maintenance Engineer @ Astra', kota: 'Bekasi', area: 'Antapani', angkatan: 2019, lulus: 2023, verified: false, aktif: true, jarak: 8.7),
  Alumni(id: 4, nama: 'Dewi Lestari', prodi: 'Administrasi Niaga', kerja: 'Business Dev @ Bukalapak', kota: 'Jakarta', area: 'Cibiru', angkatan: 2018, lulus: 2022, verified: true, aktif: true, jarak: 12.5),
  Alumni(id: 5, nama: 'Agus Salim', prodi: 'Teknik Elektro', kerja: 'Electrical Engineer @ PLN', kota: 'Surabaya', area: 'Buahbatu', angkatan: 2016, lulus: 2020, verified: true, aktif: false, jarak: 6.3),
  Alumni(id: 6, nama: 'Putri Maharani', prodi: 'Teknik Sipil', kerja: 'Site Engineer @ Wijaya Karya', kota: 'Bandung', area: 'Sarijadi', angkatan: 2019, lulus: 2023, verified: false, aktif: true, jarak: 0.8),
  Alumni(id: 7, nama: 'Fajar Nugroho', prodi: 'Teknik Informatika', kerja: 'Data Analyst @ Gojek', kota: 'Jakarta', area: 'Cileunyi', angkatan: 2017, lulus: 2021, verified: true, aktif: true, jarak: 15.2),
  Alumni(id: 8, nama: 'Maya Anggraini', prodi: 'Akuntansi', kerja: 'Auditor @ Deloitte', kota: 'Bandung', area: 'Setiabudi', angkatan: 2018, lulus: 2022, verified: true, aktif: true, jarak: 2.4),
  Alumni(id: 9, nama: 'Hendra Wijaya', prodi: 'Teknik Mesin', kerja: 'Production Supervisor @ Pindad', kota: 'Cimahi', area: 'Cimahi Utara', angkatan: 2016, lulus: 2020, verified: false, aktif: true, jarak: 3.6),
  Alumni(id: 10, nama: 'Indah Permata', prodi: 'Administrasi Niaga', kerja: 'Marketing @ Unilever', kota: 'Bogor', area: 'Padalarang', angkatan: 2019, lulus: 2023, verified: true, aktif: true, jarak: 22.0),
  Alumni(id: 11, nama: 'Yusuf Maulana', prodi: 'Teknik Elektro', kerja: 'IoT Engineer @ Telkom', kota: 'Bandung', area: 'Dago', angkatan: 2017, lulus: 2021, verified: true, aktif: true, jarak: 1.9),
  Alumni(id: 12, nama: 'Nabila Rahma', prodi: 'Teknik Sipil', kerja: 'Estimator @ Adhi Karya', kota: 'Jakarta', area: 'Margahayu', angkatan: 2018, lulus: 2022, verified: false, aktif: true, jarak: 9.4),
];

const lowonganList = <Lowongan>[
  Lowongan(id: 1, judul: 'Frontend Developer', perusahaan: 'PT Digital Oasis', lokasi: 'Bandung', tag: 'Teknik Informatika', status: 'Approved', cocok: true),
  Lowongan(id: 2, judul: 'Junior Accountant', perusahaan: 'PT Mitra Sejahtera', lokasi: 'Jakarta', tag: 'Akuntansi', status: 'Approved', cocok: false),
  Lowongan(id: 4, judul: 'Backend Engineer', perusahaan: 'Startup FinPay', lokasi: 'Remote', tag: 'Teknik Informatika', status: 'Approved', cocok: true),
  Lowongan(id: 5, judul: 'Civil Site Engineer', perusahaan: 'PT Wijaya Karya', lokasi: 'Surabaya', tag: 'Teknik Sipil', status: 'Approved', cocok: false),
];

const myApps = <Lamaran>[
  Lamaran(judul: 'Frontend Developer', perusahaan: 'PT Digital Oasis', status: 'Interview'),
  Lamaran(judul: 'Backend Engineer', perusahaan: 'Startup FinPay', status: 'Diproses'),
];

const pengumumanList = <Pengumuman>[
  Pengumuman(id: 1, judul: 'Reuni Akbar POLBAN 2026', isi: 'Daftar sekarang untuk reuni akbar di kampus POLBAN, 15 Agustus 2026.'),
  Pengumuman(id: 2, judul: 'Beasiswa Lanjut S2', isi: 'Tersedia info beasiswa S2 untuk alumni berprestasi. Cek detailnya.'),
];

const eventSlides = <EventSlide>[
  EventSlide(img: 'https://picsum.photos/seed/polban-career/600/300', judul: 'Career Day & Job Fair 2026', tanggal: '20 Juni 2026', lokasi: 'Gedung Serbaguna POLBAN'),
  EventSlide(img: 'https://picsum.photos/seed/polban-reuni/600/300', judul: 'Reuni Akbar Alumni 2026', tanggal: '15 Agustus 2026', lokasi: 'Kampus POLBAN'),
  EventSlide(img: 'https://picsum.photos/seed/polban-seminar/600/300', judul: 'Seminar Karier & Networking', tanggal: '5 Juli 2026', lokasi: 'Auditorium POLBAN'),
];

const notifList = <NotifItem>[
  NotifItem(tipe: 'nearby', teks: '2 alumni baru terdeteksi di sekitarmu (radius 5 km).', waktu: 'Baru saja'),
  NotifItem(tipe: 'verifikasi', teks: 'Pengajuan verifikasi kamu sedang direview admin.', waktu: '2 jam lalu'),
  NotifItem(tipe: 'lowongan', teks: 'Lowongan baru: Frontend Developer @ PT Digital Oasis.', waktu: '5 jam lalu'),
  NotifItem(tipe: 'event', teks: 'Career Day & Job Fair 2026 akan datang 20 Juni.', waktu: '1 hari lalu'),
  NotifItem(tipe: 'kontak', teks: 'Siti Nurhaliza menambahkan kamu ke kontak.', waktu: '2 hari lalu'),
];
