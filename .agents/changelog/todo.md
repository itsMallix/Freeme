# ✅ Todo & Checklist Konfigurasi — Freeme

Daftar langkah yang perlu kamu lakukan secara manual untuk menjalankan backend lokal, menghubungkan layanan third-party, hingga kesiapan rilis production.

---

## 1. Setup & Jalankan Backend Lokal (`Freeme_backend/`)
- [ ] **Install Bun:**
  ```bash
  curl -fsSL https://bun.sh/install | bash
  ```
- [ ] **Install Docker & Docker Compose** (untuk PostgreSQL 16 & Redis 7 lokal).
- [ ] **Salin & isi file `.env`:**
  ```bash
  cd /home/itsmallix/Projects/Freeme_backend
  cp .env.example .env
  ```
  - Ganti `JWT_ACCESS_SECRET` dan `JWT_REFRESH_SECRET` dengan string acak minimal 32 karakter.
- [ ] **Install dependency & jalankan database + Redis:**
  ```bash
  bun install
  docker compose up -d postgres redis
  ```
- [ ] **Push skema Drizzle & jalankan seed master data (Milestones 3..365 & `game_config`):**
  ```bash
  bun run db:push
  bun run db:seed
  ```
- [ ] **Jalankan unit test, typecheck, dan server development:**
  ```bash
  bun test
  bun run typecheck
  bun run dev
  ```
  - Cek `http://localhost:3000/health` untuk memastikan status `postgres: up` dan `redis: up`.

---

## 2. Uji Integrasi Flutter (`Freeme/`) ↔ Backend
- [ ] Jalankan aplikasi Flutter:
  - **Android Emulator:** langsung pakai default `http://10.0.2.2:3000/v1` (`flutter run`).
  - **HP Fisik / Server Staging:**
    ```bash
    flutter run --dart-define=API_BASE_URL=http://<IP_LOKAL_KAMU>:3000/v1
    ```
- [ ] Uji alur end-to-end:
  - Sign Up → 4 langkah Diagnose → Home (`Set Goals` → `Relapse`) → Challenge (`Habits` `+`/`-` & `Rutinitas`) → Profile (`Edit Nama`, `Logout`, `Hapus Akun`).

---

## 3. Konfigurasi Layanan Third-Party (Sebelum Beta / Production)
- [ ] **Domain & HTTPS (`Caddyfile`):**
  - Arahkan DNS domain API (misal `api.freeme.app`) ke IP VPS (Cloudflare DNS).
  - Ubah `:80` di `Freeme_backend/Caddyfile` menjadi `api.freeme.app` agar Caddy otomatis menerbitkan sertifikat SSL/TLS.
- [ ] **Google OAuth (Google Sign-In):**
  - Buat OAuth 2.0 Client ID di Google Cloud Console (Android SHA-1/SHA-256 & iOS).
  - Isi `GOOGLE_CLIENT_ID_ANDROID` dan `GOOGLE_CLIENT_ID_IOS` di `.env` backend.
- [ ] **Resend (Email Verifikasi & Reset Password):**
  - Daftar akun Resend, verifikasi domain pengirim, lalu isi `RESEND_API_KEY` di `.env`.
- [ ] **Firebase Cloud Messaging (FCM Push Notifications):**
  - Buat Firebase Project, unduh `google-services.json` (Android) & `GoogleService-Info.plist` (iOS).
  - Isi `FIREBASE_SERVICE_ACCOUNT_JSON` di `.env` backend.
- [ ] **Cloudflare R2 (Aset Shop & Backup DB Harian):**
  - Buat bucket R2 (`freeme-assets`) dan API token, lalu isi `R2_ENDPOINT`, `R2_ACCESS_KEY_ID`, `R2_SECRET_ACCESS_KEY`, `R2_BUCKET_NAME` di `.env`.
- [ ] **Sentry (Error & Crash Monitoring):**
  - Buat project Sentry untuk Flutter & Bun, lalu isi `SENTRY_DSN`.
- [ ] **RevenueCat (Fase 3 — IAP Gem & Langganan `Freeme+`):**
  - Hubungkan Google Play Billing & App Store Connect ke RevenueCat, lalu isi `REVENUECAT_WEBHOOK_SECRET`.

---

## 4. Upgrade Package Flutter untuk Production (Opsional / Tahap Berikutnya)
- [ ] Tambahkan `flutter_secure_storage` agar JWT Access/Refresh tetap tersimpan terenkripsi saat aplikasi ditutup.
- [ ] Tambahkan `drift` + `sqlite3_flutter_libs` + `path_provider` untuk persistence offline-first (streak, riwayat, habits, rutinitas).
- [ ] Upgrade routing ke `go_router` untuk declarative Auth Guard, Onboarding Guard, & Deep Linking notifikasi.
- [ ] Tambahkan `flutter_local_notifications` + `timezone` untuk pengingat rutinitas harian & jam rawan relapse (\$0 biaya server).
- [ ] Tambahkan `google_sign_in` (dan `sign_in_with_apple` wajib untuk iOS App Store).

---

## 5. Kepatuhan Store & Lanjutan Fitur (Fase 2–3)
- [x] Tombol **Hapus Akun & Semua Data** (`DELETE /v1/account`) di `ProfilePage` & backend.
- [ ] Hosting halaman **Privacy Policy** & **Terms of Service** (gratis via Cloudflare Pages / GitHub Pages).
- [ ] Implementasi **Fase 2 Backend & Frontend:** Clans (Join/Create/Member), Realtime Clan Chat (`WSS`), Weekly Boss Rush (1x serang/hari), Community Text-First Micro-Feed + moderasi (`Report`/`Block`/`EULA`).
- [ ] Implementasi **Fase 3 Backend & Frontend:** Shop & Inventory (Karakter, Kostum, Kosmetik, Pet `buff_config`) + Monetisasi `Freeme+` & `Gem Packs`.
