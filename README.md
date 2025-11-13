# 📁 File Upload System — NestJS + Multer + (S3 Presigned URL Comparison)

**Nama:** Rafie Zaidan Umara  
**NRP:** 5025231245  

---

## 🧠 Tech Stack
- **Backend:** NestJS, Multer, Node.js, Jest, Supertest  
- **Frontend:** React (Vite), Axios, Tailwind CSS  
- **Utilities:** UUID, dotenv  
- **Authentication:** JWT (JSON Web Token)  

---

## ⚙️ Project Setup & How to Run

### 🏗️ 1. Clone Repository
Clone proyek ini ke lokal:

```bash
git clone https://github.com/rafiezu/e08-file-upload-zetfizet.git
cd e08-file-upload-zetfizet
```

### 📦 2. Install Dependencies
Masuk ke folder backend dan frontend untuk menginstal dependensi:

```bash
cd backend
pnpm install
cd ../frontend
pnpm install
```

Alternatif: gunakan `npm install` jika tidak menggunakan pnpm.

### ⚙️ 3. Environment Setup
Buat file `.env` di folder backend dengan konfigurasi dasar berikut:

```env
JWT_SECRET=your_jwt_secret_key
UPLOAD_PATH=./uploads
PORT=3000
```

Jika Anda memiliki konfigurasi S3 (opsional):

```env
AWS_ACCESS_KEY_ID=your_access_key
AWS_SECRET_ACCESS_KEY=your_secret_key
AWS_REGION=ap-southeast-1
AWS_S3_BUCKET=your_bucket_name
```

### ▶️ 4. Jalankan Backend (NestJS)

```bash
cd backend
pnpm run start:dev
```

Server akan berjalan di:

```
http://localhost:3000
```

Endpoint utama upload:

```
POST /upload
```

Gunakan form-data dengan field `file` untuk mengunggah gambar.

### 💻 5. Jalankan Frontend (React)

```bash
cd frontend
pnpm run dev
```

Frontend akan berjalan di:

```
http://localhost:5173
```

Gunakan antarmuka untuk memilih dan mengunggah gambar ke backend.

### 🧪 6. Jalankan Pengujian (E2E Test)

```bash
cd backend
pnpm run test:e2e
```

Jika konfigurasi benar, hasil akan menampilkan:

```
PASS  test/app.e2e-spec.ts
Test Suites: 1 passed, 1 total
Tests:       all passed
```

---

## 🧩 Comparison: Multer Local Storage vs AWS S3 Presigned URL

| Aspek            | Multer (Local Storage)          | AWS S3 (Presigned URL)                      |
|-----------------|--------------------------------|--------------------------------------------|
| Penyimpanan      | File disimpan di server lokal   | File dikirim langsung ke bucket S3         |
| Kecepatan Upload | Cepat untuk pengujian lokal     | Lebih efisien untuk deployment besar       |
| Keamanan         | Bergantung pada server lokal    | Presigned URL bersifat sementara dan aman |
| Biaya            | Gratis (server sendiri)         | Tergantung pemakaian AWS                   |
| Skalabilitas     | Kurang cocok untuk file besar   | Cocok untuk produksi dan file besar        |
| Kemudahan Setup  | Sangat mudah                    | Butuh konfigurasi AWS SDK dan izin IAM     |

---

## 🧾 Kesimpulan
Multer Local Storage digunakan dalam proyek ini karena mudah diimplementasikan, cocok untuk pengujian lokal, dan tidak memerlukan konfigurasi AWS.  

S3 Presigned URL lebih unggul untuk produksi skala besar karena lebih aman, efisien, dan scalable.  

Untuk tahap pengembangan, Multer Local Storage adalah pilihan ideal, namun jika sistem akan dikembangkan ke cloud, S3 Presigned URL sebaiknya dipertimbangkan.

---

## ✨ Author
Rafie Zaidan Umara  
NRP: 5025231245  
Teknik Informatika — Institut Teknologi Sepuluh Nopember (ITS)

