# 📝 Changelog — Freeme & Freeme_backend

## [2026-11-26] — Core RPG Mechanics, State Management, UI Polish & Custom Backend MVP

### 📱 Frontend (`Freeme/`)

#### State Management & Networking
- **Baru:** `lib/core/network/api_client.dart` — HTTP client berbasis `dart:io` dengan injeksi Bearer JWT, auto-refresh token pada HTTP `401`, konfigurasi `--dart-define=API_BASE_URL=...`, serta penanganan error jaringan.
- **Baru:** `lib/features/auth/presentation/providers/auth_provider.dart` — Manajemen sesi login/register/logout/delete account & sinkronisasi diagnose dengan fallback mode lokal otomatis jika server backend belum berjalan.
- **Baru:** `lib/features/diagnose/presentation/providers/diagnose_provider.dart` — State 4 langkah Diagnose (Display Name, Gender, Character, multi-select Alasan Kuat) + kalkulasi tier severity (`mild` / `moderate` / `severe`) dan rekomendasi target hari awal.
- **Baru:** `lib/features/home/presentation/providers/user_stats_provider.dart` — State stat RPG (`HP`, `Level`, `EXP`, `Coin`, `Gem`), kalkulasi multi-level-up, statistik total habit/rutinitas, serta aturan *Kelelahan* (HP = 0 pulih ke 100 dengan penalti ringan tanpa mereset streak PMO).
- **Baru:** `lib/features/home/presentation/providers/streak_provider.dart` — Timer realtime 1 detik, siklus progress 24 jam lokal (`00:00`–`23:59`), state machine `Set Goals` ↔ `Relapse` ↔ `Completed`, auto-unlock 6 Milestone Streak (`3, 7, 30, 90, 120, 365` hari), `Streak Terbanyak`, `Total Relapse`, dan `Riwayat Perjalanan`.
- **Baru:** `lib/features/challenge/presentation/providers/challenge_provider.dart` — State & CRUD Habits (`+` reward dengan soft-cap 5x/hari, `-` HP penalty per tingkat kesulitan) dan Rutinitas (checklist dinamis, reward EXP & Coin tanpa HP penalty).
- **Diubah:** `lib/main.dart` — Registrasi seluruh provider di `MultiProvider` (termasuk `ChangeNotifierProxyProvider` untuk `StreakProvider` ↔ `UserStatsProvider`).

#### Auth & Onboarding Diagnose
- **Diubah:** `lib/features/auth/presentation/pages/sign_in_page.dart` — Menghapus field `Username`, menambah toggle password visibility, tombol `Lupa Kata Sandi?`, validasi form, loading indicator, dan routing `isOnboarded`.
- **Diubah:** `lib/features/auth/presentation/pages/sign_up_page.dart` — Menghubungkan form ke `AuthProvider` dengan validasi email, panjang kata sandi, dan konfirmasi kata sandi.
- **Diubah:** `lib/features/diagnose/presentation/pages/diagnose_name_page.dart` — Chip rekomendasi nama interaktif (klik langsung mengisi `TextField` + highlight `primaryPastelOrange`) dan validasi 3–20 karakter.
- **Diubah:** `lib/features/diagnose/presentation/pages/diagnose_avatar_page.dart` — Pilihan gender `Laki-laki` (aksen Biru) dan `Perempuan` (aksen Pink) yang memfilter karakter pada tahap berikutnya.
- **Diubah:** `lib/features/diagnose/presentation/pages/diagnose_info_page.dart` — Preview karakter SVG sesuai gender (`char_1.svg` / `char_2.svg`) + grid 3×2 dengan slot *Segera/Locked*.
- **Diubah:** `lib/features/diagnose/presentation/pages/diagnose_detail_page.dart` — Mengganti placeholder `"Testis"` dengan 8 alasan nyata multi-select (minimal 1), inisialisasi `UserStatsProvider`, dan sinkronisasi ke backend.

#### Home, Challenge, Profile & Navigasi
- **Diubah:** `lib/features/home/presentation/widgets/character_stats.dart` — Avatar & progress bar dinamis + perbaikan layout responsif `Row(mainAxisAlignment: MainAxisAlignment.spaceBetween)` di dalam `Expanded` agar label `Nyawa`, `Exp`, dan `Gem` selalu rata kanan.
- **Diubah:** `lib/features/home/presentation/pages/home_page.dart` & `set_goals_dialog.dart` — Circular progress 24 jam warna kuning (`0` saat idle, `current/target` saat aktif), counter realtime, tombol `Set Goals` ↔ `Relapse` + dialog konfirmasi, modal selebrasi saat target tercapai, dan bottom sheet *Lihat Semua* Riwayat Perjalanan.
- **Diubah:** `lib/features/home/presentation/widgets/milestone_streak_list.dart`, `milestone_streak_model.dart`, & `history_path.dart` — Terhubung ke `StreakProvider`, perbaikan typo `356 Hari` → `365 Hari`, default semua milestone terkunci (`badge_0.png`), dan empty state riwayat.
- **Diubah:** `lib/features/challenge/presentation/pages/challenge_page.dart`, `challenge_habits_page.dart`, `challenge_routine_page.dart`, `habits_card.dart`, `routine_card.dart`, `habits_model.dart`, `routine_model.dart` — Interaksi `+`/`-` Habits, checkbox + bottom sheet sub-checklist Rutinitas, serta form tambah Habit & Rutinitas yang berfungsi penuh.
- **Diubah:** `lib/features/profile/presentation/pages/profile_page.dart` — Sinkronisasi avatar, nama, level, dan statistik total live + fitur **Edit Display Name**, **Logout**, dan **Hapus Akun & Semua Data** (`DELETE /v1/account`).
- **Diubah:** `lib/features/main_navigation/presentation/pages/main_page.dart` — Menghubungkan tombol Shop di AppBar ke `AppRouter.shop` dan memperbaiki typo `"Challange"` → `"Challenge"`.

#### UI/UX Polish
- **Diubah:** `lib/main.dart` & `lib/features/diagnose/presentation/pages/diagnose_avatar_page.dart` — Mengatur `ThemeData` ke `Brightness.dark` dengan latar `AppColors.primaryDarkPurple`, `FadeUpwardsPageTransitionsBuilder`, `NoSplash.splashFactory`, serta menghapus `boxShadow` glow berlebih untuk menghilangkan blink putih saat pindah halaman dan melembutkan efek sentuh.

---

### 🖥️ Backend (`../Freeme_backend/`)
- **Dokumentasi:** `.agents/plan/backend_plan.md` & `SETUP_CONFIG.md`.
- **Infrastruktur:** `package.json`, `tsconfig.json`, `drizzle.config.ts`, `.env.example`, `.gitignore`, `Dockerfile`, `docker-compose.yml` (`Bun` + `PostgreSQL 16` + `Redis 7` + `Caddy`), `Caddyfile`.
- **Database Schema & Seed:** `src/db/schema/{auth,profile,streak,challenge,index}.schema.ts` + `src/db/seed.ts`.
- **Core & Middlewares:** `src/config/{env,database,redis}.ts`, `src/utils/{errors,jwt,timezone}.ts`, `src/middlewares/{auth,error,rate-limit}.middleware.ts`, `src/modules/home/game-engine.service.ts`.
- **API Modules (Fase 1):** `auth.routes.ts`, `diagnose.routes.ts`, `home.routes.ts`, `challenge.routes.ts`, `profile.routes.ts`.
- **Server, Realtime, Jobs & Test:** `src/app.ts` (`/health` & routing `/v1/*`), `src/ws/ws.handler.ts`, `src/jobs/scheduler.ts`, `src/index.ts`, dan `tests/unit/game-engine.test.ts`.
