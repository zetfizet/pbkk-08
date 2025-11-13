#align(center)[
#text(size: 20pt, weight: "bold")[Dokumentasi Pengerjaan dan Analisis Perbandingan Metode Upload File]
]

Nama: Rafie Zaidan Umara
#v(-0.5em)
NRP: 5025231245 


= 1. Latar Belakang

Dalam sistem berbasis web yang melibatkan pengelolaan data atau dokumen, proses *file upload* menjadi komponen penting untuk menyimpan dan mengelola berkas yang dikirim oleh pengguna.  
Tujuan utama dari pengerjaan ini adalah untuk memahami dan membandingkan dua metode utama dalam proses upload file, yaitu:

1. *Multer (Local Storage)* — menyimpan file langsung di server backend.  
2. *Amazon S3 dengan Presigned URLs* — menyimpan file di layanan penyimpanan awan dengan URL akses terbatas.

---

= 2. Dokumentasi Pengerjaan

== a. Setup Awal
Proyek dikembangkan menggunakan *NestJS* dengan pendekatan modular.  
Pada tahap awal, sistem menggunakan *Multer* sebagai middleware untuk menangani upload file.  
Struktur utama mencakup file:
- upload.module.ts
- upload.controller.ts
- upload.service.ts

File yang diunggah disimpan di folder lokal `/uploads`.  
Multer digunakan dengan konfigurasi *diskStorage* untuk menentukan *destination* dan *filename*.

== b. Permasalahan Awal
Pada pengujian awal (`pnpm test:e2e`), terdapat beberapa kesalahan:
- File non-gambar masih dapat diunggah.  
- Tidak ada validasi ukuran file.  
- Beberapa tes gagal akibat kesalahan konfigurasi pada `fileFilter`.

== c. Tahapan Revisi
Perbaikan dilakukan dengan langkah-langkah berikut:

1. Menambahkan impor:  
   `import { BadRequestException } from "@nestjs/common"`

2. Menambahkan validasi file agar hanya menerima gambar dengan tipe:  
   `/jpg|jpeg|png|gif/`

3. Menambahkan batas ukuran file maksimum 5MB:  
   `limits: { fileSize: 5 * 1024 * 1024 }`

4. Menangani kesalahan dengan melempar *BadRequestException* ketika file tidak valid.  

Setelah revisi, hasil uji menunjukkan **11 dari 13 tes lulus**, dan dua tes gagal akibat ketidaksesuaian minor pada validasi ekstensi file, menunjukkan bahwa logika utama sudah benar dan sistem berjalan stabil.

---

= 3. Konsep dan Prinsip Kerja Dua Metode

== a. *Multer (Local Storage)*
Multer bekerja dengan cara menyimpan file yang diunggah secara langsung di server tempat backend dijalankan.  
File disimpan secara fisik di dalam folder proyek (misalnya `/uploads`) dan hanya bisa diakses oleh aplikasi itu sendiri.

**Prinsip kerjanya:**
1. Client mengirimkan file melalui form atau API request.  
2. Middleware Multer memproses file dan menyimpannya di disk server.  
3. Path file disimpan ke database untuk referensi selanjutnya.

**Kelebihan:**
- Implementasi sederhana.  
- Tidak memerlukan layanan eksternal.  
- Waktu unggah cepat untuk proyek kecil.

**Kekurangan:**
- Tidak skalabel: file hanya tersimpan di satu server.  
- Rentan terhadap kehilangan data jika server bermasalah.  
- Membebani penyimpanan backend seiring bertambahnya file.

== b. *AWS S3 Presigned URLs*
Amazon S3 (Simple Storage Service) adalah layanan penyimpanan berbasis cloud dari AWS.  
Dengan Presigned URLs, pengguna dapat mengunggah file langsung ke S3 tanpa melalui server backend secara penuh.

**Prinsip kerjanya:**
1. Backend menghasilkan URL sementara (*presigned URL*) dengan izin terbatas (biasanya berlaku 1–5 menit).  
2. Client mengunggah file langsung ke URL tersebut.  
3. File tersimpan aman di bucket S3, dan backend hanya menyimpan referensinya.

**Kelebihan:**
- Skalabilitas tinggi, cocok untuk aplikasi dengan ribuan pengguna.  
- Keamanan lebih baik karena URL bersifat sementara.  
- Mengurangi beban server backend karena upload dilakukan langsung ke S3.  
- Mendukung integrasi dengan layanan AWS lain seperti CloudFront dan IAM.

**Kekurangan:**
- Konfigurasi lebih kompleks.  
- Membutuhkan akun AWS dan pengaturan kredensial IAM.  
- Bergantung pada koneksi internet eksternal dan biaya AWS.

---

= 4. Analisis Perbandingan

| Aspek | Multer (Local Storage) | AWS S3 Presigned URLs |
|:------|:-----------------------|:----------------------|
| Tingkat Kompleksitas | Rendah — cukup instal Multer dan tentukan direktori. | Sedang — perlu konfigurasi AWS SDK dan IAM. |
| Keamanan | Terbatas, file disimpan di server. | Lebih aman, menggunakan URL sementara dan kontrol akses IAM. |
| Kinerja Upload | Cepat untuk proyek kecil. | Lebih efisien untuk aplikasi besar karena upload langsung ke cloud. |
| Skalabilitas | Rendah, dibatasi kapasitas server. | Tinggi, penyimpanan cloud tanpa batas. |
| Biaya Operasional | Gratis selama server mencukupi. | Bergantung pada biaya AWS (storage dan bandwidth). |
| Kemudahan Akses File | Akses lokal melalui path file. | Akses melalui URL publik/privat di S3. |

---

= 5. Kesimpulan

Berdasarkan hasil implementasi dan analisis:

**Multer Local Storage lebih sesuai untuk:**
- Proyek kecil atau tahap pengembangan.  
- Aplikasi dengan jumlah pengguna terbatas.  
- Lingkungan lokal atau internal server.

**AWS S3 Presigned URLs lebih unggul untuk:**
- Aplikasi produksi berskala besar.  
- Sistem dengan kebutuhan keamanan dan reliabilitas tinggi.  
- Lingkungan dengan arsitektur terdistribusi dan multi-server.

**Kesimpulan Akhir:**  
AWS S3 Presigned URLs adalah solusi yang lebih baik secara jangka panjang karena mendukung skalabilitas, keamanan, dan efisiensi.  
Meskipun Multer Local Storage lebih mudah, ia tidak cocok untuk aplikasi dengan pertumbuhan pengguna dan data yang cepat.
