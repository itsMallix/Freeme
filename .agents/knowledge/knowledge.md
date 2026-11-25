# 📘 Freeme — Project Knowledge Base

> **Terakhir diperbarui:** 25 November 2026

---

## 1. Ringkasan Proyek

**Freeme** adalah aplikasi mobile Flutter bertema **gamifikasi** yang dirancang untuk membantu pengguna melawan kecanduan PMO (Pornografi, Masturbasi, Orgasme). Aplikasi ini menggunakan pendekatan **RPG / game** — pengguna memiliki karakter, level, coin, streak, milestone, challenge (habits & routine), clan, dan komunitas untuk saling mendukung. Bahasa UI utama adalah **Bahasa Indonesia**.

- **Platform:** Flutter (Android, iOS, Web, macOS, Linux, Windows)
- **SDK:** Dart `>=3.1.0 <4.0.0`
- **Versi:** `1.0.0+1`
- **Package Name:** `com.example.freeme`

---

## 2. Design System

### 2.1 Tema Umum

| Aspek | Detail |
|---|---|
| **Mode** | Dark mode — seluruh app menggunakan background gelap (`primary_darkPurple` #281b41) |
| **Material Version** | Material 3 (`useMaterial3: true`) |
| **Nuansa Visual** | Futuristik, gaming, RPG-style dengan aksen neon/vibrant di atas latar gelap |
| **Border Radius** | Dominan `10px` – `15px` (rounded corners konsisten) |
| **Elevation** | Minimal — kebanyakan flat dengan border outline (`primary_electricIndigo`) |
| **Icon Style** | Material Icons (rounded variant), SVG custom untuk logo dan karakter |
| **Image Format** | Dominan SVG (via `flutter_svg`), badge menggunakan PNG |

### 2.2 Font / Typography

**Font Family:** `CeraRoundPro` (custom font — rounded, friendly, modern)

| Token | Weight | Size | Penggunaan |
|---|---|---|---|
| `heading1` | Bold | 24px | Judul utama halaman |
| `heading2` | Bold | 20px | Sub-judul section |
| `subtitle1` | Bold | 18px | Label section, stats |
| `subtitle2` | Bold | 16px | Label card, tab |
| `subtitle3` | Bold | 14px | Label kecil, button text |
| `bodyText1` | Medium (w500) | 16px | Body text utama, input field |
| `bodyText2` | Medium (w500) | 14px | Body text sekunder |
| `contentText` | Normal | 16px | Konten/paragraf |
| `caption` | Normal | 12px | Timestamp, label minor |

> **Catatan:** Semua text style default `color: Colors.black`, lalu di-override via `.copyWith(color: ...)` sesuai konteks (umumnya `neutral_white` atau `primary_pastelOrange`).

Font file yang tersedia (terdaftar di pubspec):
- `ceraRoundPro-Bold.otf`
- `ceraRoundPro-Regular.otf`
- `ceraRoundPro-Medium.otf`

Font file tambahan (belum di-register):
- `ceraRoundPro-Black.otf`
- `ceraRoundPro-Light.otf`
- `ceraRoundPro-Thin.otf`

---

## 3. Color Palette

### 3.1 Warna Primer

| Nama Token | Hex | Preview | Penggunaan |
|---|---|---|---|
| `primary_darkPurple` | `#281b41` | 🟣 | Background utama app, scaffold, appbar |
| `primary_electricIndigo` | `#7622ff` | 🟣 | Border card, aksen outline, separator |
| `primary_pastelOrange` | `#ffb942` | 🟠 | Aksen utama — selected item, label penting, coin, streak |

### 3.2 Warna Sekunder

| Nama Token | Hex | Preview | Penggunaan |
|---|---|---|---|
| `secondary_cyanCornflower` | `#2895CD` | 🔵 | Onboarding page 2, gradient button |
| `secondary_grapePurple` | `#6132B4` | 🟣 | Dialog background, onboarding page 1 |
| `secondary_ufoGreen` | `#3CDE6A` | 🟢 | HP bar karakter, indikator positif |
| `secondary_rajah` | `#FEBE5D` | 🟡 | Timeline dot, indikator aktivitas |
| `secondary_aztecGold` | `#BE8E46` | 🟤 | Aksen gold, dekorasi |

### 3.3 Warna Tersier

| Nama Token | Hex | Preview | Penggunaan |
|---|---|---|---|
| `tertiary_erieBlack` | `#1a181d` | ⚫ | Background sangat gelap |
| `tertiary_paleViolet` | `#BCA8FF` | 💜 | Aksen violet soft |
| `tertiary_gunMetal` | `#30283F` | ⬛ | Background container/card sekunder |

### 3.4 Warna Status & Netral

| Nama Token | Hex | Penggunaan |
|---|---|---|
| `negative_fieryRose` | `#ff517b` | Error, danger, relapse, like icon, onboarding page 3 |
| `neutral_white` | `#ffffff` | Teks utama, icon |
| `neutral_metallicSilver` | `#a7a4ae` | Teks sekunder/disabled, hint text, unselected nav |

### 3.5 Gradien

| Nama Token | Warna | Tipe | Penggunaan |
|---|---|---|---|
| `gradient_icterineBeer` | `#fff960` → `#ff8c22` | Linear | Tombol Sign Up, dot indicator aktif |
| `gradient_crayolaBlue` | `#5adbed` → `#29aed8` | Linear | Tombol Set Goals, aksen biru |
| `gradient_turquoiseGreen` | `#a1f1c7` → `#23bf4e` | Linear | Stat bar hijau |
| `gradient_awesomePurple` | `#ff60e6` → `#ff2264` | Linear | Stat bar pink/daya serang |
| `gradient_blindDark` | `#281b41` → `#281b41` | Linear | Dot indicator non-aktif (sama dengan bg) |
| `gradient_voidPurple` | `#F260FF` → `#7622FF` | Radial | FAB utama (Clans) |

### 3.6 Warna Tambahan (hardcoded)

| Hex | Lokasi | Penggunaan |
|---|---|---|
| `#412871` | `home_bannerObjective.dart` | Background banner Misi Objektif |
| `#393248` | `bottom_bar.dart` | Background BottomNavigationBar |

---

## 4. Ciri Khas Proyek

### 4.1 Konsep Gamifikasi

- **Karakter RPG** — Pengguna memiliki avatar karakter dengan stat bar (HP, Shield, Attack) yang ditampilkan sebagai linear progress bar berwarna gradient
- **Level & Coin** — Sistem leveling dan mata uang virtual (coin) ditampilkan di header
- **Streak Counter** — Penghitung hari bebas PMO dengan circular progress indicator
- **Milestone Streak** — Badge/pencapaian horizontal scroll list (badge_0 sampai badge_6)
- **Riwayat Perjalanan** — Timeline history aktivitas pengguna
- **Misi Objektif** — Sistem quest/misi dengan progress bar (0/5)
- **Challenge** — Dua tipe: Habits (kebiasaan baik) dan Rutinitas (jadwal harian)

### 4.2 Fitur Sosial

- **Clans** — Sistem guild/clan tempat pengguna bergabung bersama, dengan fitur chat, mission bersama, create dan join clan
- **Community** — Forum/feed sosial dengan tab: Trending, Terbaru, Tersimpan; fitur like, comment, save/bookmark

### 4.3 Alur Pengguna (User Flow)

```
Splash Screen (2 detik)
  → Onboarding (3 halaman, skip button)
    → Auth Screen (Sign In / Sign Up)
      → Diagnose Flow (4 langkah):
        1. Set Display Name (dengan saran nama gaming)
        2. Pilih karakter avatar
        3. Info edukasi tentang dampak PMO
        4. Info detail organ tubuh terdampak
      → Main Screen (Bottom Navigation)
        ├── Home (streak, stats, goals, milestone, history)
        ├── Challenge (Habits / Rutinitas tabs)
        ├── Clans (FAB center — join, create, chat, mission)
        ├── Community (Trending, Terbaru, Tersimpan)
        └── Profile (stats, milestone, objective cards)
```

### 4.4 Pola UI yang Konsisten

- Background scaffold selalu `primary_darkPurple`
- Card menggunakan `BorderRadius.circular(10-15)` dengan border `primary_electricIndigo`
- Text putih di atas background gelap, aksen `primary_pastelOrange` untuk data penting
- Gradient buttons untuk CTA utama
- SVG assets untuk ilustrasi dan karakter
- FAB di tengah bottom navigation dengan gradient `voidPurple`
- Bottom navigation bar dengan rounded top corners

---

## 5. Arsitektur & State Management

### 5.1 State Management: **GetX**

Package: `get: ^4.6.6`

| Penggunaan GetX | Detail |
|---|---|
| **Navigasi** | `Get.to()`, `Get.offAll()`, `Get.back()` — dipakai di seluruh app untuk navigasi antar screen |
| **Dialog** | `Get.dialog()` — untuk menampilkan dialog (contoh: Set Goals dialog) |
| **App Root** | `GetMaterialApp` sebagai root widget di `main.dart` |
| **Reactive State** | Belum digunakan — belum ada `GetxController`, `Obx`, atau `.obs` |

> **Status saat ini:** GetX hanya dipakai untuk **navigasi** dan **dialog**. Belum ada implementasi reactive state management (controller, observable). State lokal masih menggunakan `StatefulWidget` + `setState()`.

### 5.2 Pola State Lokal

| Widget | State Pattern | Keterangan |
|---|---|---|
| `MainScreen` (bottom_bar) | `StatefulWidget` + `setState` | `PageController`, `_currentIndex` untuk navigasi tab |
| `ScreenOnBoarding` | `StatefulWidget` + `setState` | `PageController`, `_pageIndex` untuk halaman onboarding |
| `ScreenSplash` | `StatefulWidget` | `Future.delayed` di `initState` untuk auto-navigate |
| `ScreenChallangeMain` | `StatefulWidget` + `TabController` | `SingleTickerProviderStateMixin` untuk tab Habits/Rutinitas |
| Semua screen lainnya | `StatelessWidget` | Data hardcoded, belum ada dynamic state |

### 5.3 Dependencies

| Package | Versi | Fungsi |
|---|---|---|
| `get` | ^4.6.6 | Navigasi, dialog, state management (partial) |
| `flutter_svg` | ^2.0.9 | Render SVG assets |
| `percent_indicator` | ^4.2.3 | Circular & linear progress indicator (streak, stats) |
| `cupertino_icons` | ^1.0.2 | iOS-style icons (default Flutter) |
| `flutter_lints` | ^2.0.0 | Lint rules (dev dependency) |

---

## 6. Struktur Folder

```
lib/
├── main.dart                           # Entry point — GetMaterialApp → ScreenSplash
│
├── component/                          # Reusable UI components (per-screen)
│   ├── theme/
│   │   ├── system_color.dart           # ColorSystem — semua warna & gradient
│   │   └── system_typography.dart      # TypographySystem — semua text style
│   │
│   ├── screen_home/
│   │   ├── home_bannerObjective.dart   # Banner misi objektif card
│   │   ├── home_characterStats.dart    # Character avatar + stat bars (HP, Shield, Attack)
│   │   ├── home_historyPath.dart       # Timeline riwayat perjalanan
│   │   ├── home_milestoneStreak.dart   # Horizontal scroll milestone badges
│   │   └── home_setGoalsDialog.dart    # Dialog set goals (tidak dipakai langsung)
│   │
│   ├── screen_challenge/
│   │   ├── challenge_habitsCard.dart   # Card list habits challenge
│   │   └── challenge_routineCard.dart  # Card list routine challenge
│   │
│   ├── screen_clans/
│   │   └── clans_join_card.dart        # Card list clan yang bisa di-join
│   │
│   ├── screen_community/
│   │   ├── community_terbaru.dart      # Feed konten terbaru
│   │   ├── community_tersimpan.dart    # Feed konten tersimpan
│   │   └── community_trending.dart     # Feed konten trending
│   │
│   ├── screen_onboarding/
│   │   └── component_dots.dart         # Diamond-shaped dot indicator (rotated 45°)
│   │
│   ├── screen_profile/
│   │   └── card_objective.dart         # Card objective di profile (placeholder)
│   │
│   └── bottom_bar.dart                 # MainScreen — scaffold + PageView + BottomNav + FAB
│
├── model/                              # Data models (plain Dart classes)
│   ├── model_challenge/
│   │   ├── model_habits.dart           # HabitsData {title, description}
│   │   └── model_routine.dart          # RoutineData {title, description, start, finish}
│   │
│   ├── model_clans/
│   │   └── model_clans_join.dart       # ClanList {title, space, description, sign}
│   │
│   ├── model_community/
│   │   ├── model_terbaru_card.dart     # CommunityTerbaruCard {profile, badge, name, ...}
│   │   ├── model_tersimpan_card.dart   # CommunityTersimpanCard {profile, badge, name, ...}
│   │   └── model_trending_card.dart    # CommunityTrendigCard {profile, badge, name, ...}
│   │
│   ├── model_homeScreen/
│   │   └── model_milestoneStreak.dart  # MilestoneStreak {imagePath, title, description}
│   │
│   ├── model_onBoarding/
│   │   └── model_onboarding.dart       # OnBoarding {heading, title, image, subtitle, content}
│   │
│   └── model_profile/
│       └── model_card_objective.dart   # ObjectiveCard {title, image}
│
├── views/                              # Screen pages
│   ├── screen_splash/
│   │   └── screen_splash.dart          # Splash screen (2s delay → Onboarding)
│   │
│   ├── screen_onBoarding/
│   │   └── screen_onBoarding.dart      # 3-page onboarding (PageView)
│   │
│   ├── screen_authentication/
│   │   ├── screen_auth.dart            # Auth landing (tabs Sign In / Sign Up)
│   │   ├── screen_signIn.dart          # Form sign in (email, password, Google)
│   │   └── screen_signUp.dart          # Form sign up (email, password, confirm, Google)
│   │
│   ├── screen_diagnose/
│   │   ├── screen_diagnose_1.dart      # Set display name
│   │   ├── screen_diagnose_2.dart      # Pilih avatar karakter
│   │   ├── screen_diagnose_3.dart      # Info edukasi dampak PMO
│   │   └── screen_diagnose_4.dart      # Info detail organ terdampak
│   │
│   ├── screen_home/
│   │   ├── screen_home.dart            # Home screen utama (streak, stats, goals)
│   │   └── screen_home_objective.dart  # Detail misi objektif
│   │
│   ├── screen_challange/
│   │   ├── screen_challange_main.dart  # Challenge tabs (Habits / Rutinitas)
│   │   ├── screen_challange_habits.dart    # Form tambah habits baru
│   │   └── screen_challange_routine.dart   # Form tambah routine baru
│   │
│   ├── screen_clans/
│   │   ├── screen_clans_main.dart      # Landing clan
│   │   ├── screen_clans_join.dart      # List clan yang bisa di-join
│   │   ├── screen_clans_create.dart    # Form buat clan baru
│   │   ├── screen_clans_details.dart   # Detail clan
│   │   ├── screen_clans_chats.dart     # Chat dalam clan
│   │   └── screen_clans_mission.dart   # Misi bersama clan
│   │
│   ├── screen_community/
│   │   ├── screen_community_main.dart  # Community feed (tabs)
│   │   ├── screen_community_post.dart  # Buat post baru
│   │   └── screen_community_trending.dart  # Detail trending
│   │
│   ├── screen_profile/
│   │   └── screen_profile.dart         # Profil pengguna (stats, milestone, objective)
│   │
│   └── screen_shop/
│       └── screen_shop.dart            # Shop screen (placeholder/kosong)

assets/
├── fonts/
│   ├── ceraRoundPro-Black.otf
│   ├── ceraRoundPro-Bold.otf
│   ├── ceraRoundPro-Light.otf
│   ├── ceraRoundPro-Medium.otf
│   ├── ceraRoundPro-Regular.otf
│   └── ceraRoundPro-Thin.otf
│
└── images/
    ├── logo_app.svg                    # Logo app
    ├── logo_app_full.svg               # Logo app full (dipakai di splash & appbar)
    ├── logo_app_white.svg              # Logo app putih
    ├── bg_app_login.svg                # Background halaman login
    ├── character/
    │   └── char_1.svg                  # Karakter avatar 1
    ├── component/
    │   ├── blink.svg                   # Ikon blink (banner objektif)
    │   ├── fist.svg                    # Ikon fist (FAB center)
    │   ├── sparkle.svg                 # Ikon sparkle
    │   └── badge/
    │       ├── badge_0.png – badge_6.png   # Badge milestone streak (7 badge)
    ├── screen_clans/
    │   ├── clans_bg_main.png           # Background clan
    │   ├── clans_bg_main.svg           # Background clan (SVG)
    │   └── clans_char.svg              # Karakter clan
    ├── screen_home/
    │   ├── objective_banner.svg        # Banner misi objektif
    │   └── objective_medal.svg         # Medal objektif
    └── screen_onBoarding/
        ├── onboarding_1.svg            # Ilustrasi onboarding 1
        ├── onboarding_2.svg            # Ilustrasi onboarding 2
        └── onboarding_3.svg            # Ilustrasi onboarding 3
```

---

## 7. Pola Arsitektur

### 7.1 Pattern Saat Ini

Proyek menggunakan pola **Screen-Component-Model** sederhana tanpa arsitektur formal (bukan MVC/MVVM/Clean Architecture):

```
views/       → Halaman screen (UI + logika tampilan)
component/   → Widget reusable per-screen
model/       → Plain data class (tanpa method/logic)
```

### 7.2 Navigasi

- **Antar screen utama:** `PageView` + `BottomNavigationBar` di `MainScreen`
- **Push screen baru:** `Get.to()` / `Navigator.push()`
- **Replace stack:** `Get.offAll()` (splash → onboarding, auth → diagnose → main)
- **Kembali:** `Get.back()`
- **Dialog:** `Get.dialog()`

### 7.3 Data Flow

Saat ini semua data **hardcoded** di dalam widget/component. Belum ada:
- ❌ Backend / API integration
- ❌ Local database (Hive, sqflite, shared_preferences)
- ❌ GetxController / reactive state
- ❌ Repository pattern
- ❌ Dependency injection

---

## 8. Catatan & Area Pengembangan

| Area | Status | Catatan |
|---|---|---|
| Backend Integration | ❌ Belum ada | Semua data hardcoded |
| Auth Implementation | ❌ UI only | Form sign in/up ada tapi belum konek ke Firebase/backend |
| GetX Controller | ❌ Belum ada | Hanya navigasi, belum reactive state |
| Shop Screen | ❌ Placeholder | Scaffold kosong |
| Profile Objective Card | ❌ Placeholder | Widget kosong |
| Responsive Layout | ❌ Hardcoded | Beberapa ukuran hardcoded (280px, 0.44*width) |
| Dark/Light Theme Toggle | ❌ Dark only | Tidak ada switcher tema |
| Internationalization | ❌ Hardcoded ID | Teks Bahasa Indonesia langsung di widget |
| Error Handling | ❌ Belum ada | Tidak ada try-catch atau error state |
| Testing | ❌ Minimal | Hanya default widget_test.dart |

---

## 9. Konvensi Penamaan

| Kategori | Pattern | Contoh |
|---|---|---|
| File screen | `screen_[nama].dart` | `screen_home.dart`, `screen_splash.dart` |
| File component | `[screen]_[nama].dart` | `home_bannerObjective.dart`, `challenge_habitsCard.dart` |
| File model | `model_[nama].dart` | `model_habits.dart`, `model_onboarding.dart` |
| Folder views | `screen_[nama]/` | `screen_home/`, `screen_clans/` |
| Folder component | `screen_[nama]/` | `screen_home/`, `screen_challenge/` |
| Folder model | `model_[nama]/` | `model_challenge/`, `model_community/` |
| Class warna | `ColorSystem.[tier]_[namaWarna]` | `ColorSystem.primary_darkPurple` |
| Class typography | `TypographySystem.[token]` | `TypographySystem.heading1` |
| Class screen | `Screen[Nama]` | `ScreenHome`, `ScreenSplash` |

> **Catatan:** Ada inkonsistensi ejaan — folder `screen_challange` (typo, seharusnya "challenge"), import path kadang `screen_authenticaation` (double 'a').
