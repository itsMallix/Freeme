# 🛡️ Freeme — Master Plan Arsitektur, Mekanik Fitur & Kesiapan Production

> **Status Dokumen:** Production Blueprint v1.0  
> **Status Dokumen:** Production Blueprint v2.0 (Custom Backend Edition)  
> **Target Aplikasi:** Freeme (Flutter Gamified Anti-PMO Recovery App)  
> **Lingkup:** Alur Sistem, Alur Data, Alur Bisnis, Mekanik Fitur, Keputusan Arsitektur (ADR), Dependency & Third-Party, serta Estimasi Biaya Production.
> **Stack Utama:** Flutter (`Provider` + `go_router` + `Drift`) + Custom Backend (**`Bun` + `Hono` + `Drizzle ORM` + `PostgreSQL` + `Redis`**)  
> **Lingkup:** Alur Sistem, Alur Data, Alur Bisnis, Mekanik Fitur, Arsitektur & Kontrak API Custom Backend, Keputusan Arsitektur (ADR), Dependency & Third-Party, serta Estimasi Biaya Production.

---

## 1. Audit Kondisi Codebase Saat Ini

Berdasarkan analisis terhadap struktur proyek aktual di `lib/` dan `pubspec.yaml` (dibandingkan dengan catatan lama di `knowledge.md`):

| Aspek | Kondisi Aktual di Codebase | Catatan & Tindakan |
|---|---|---|
| **Arsitektur Folder** | Sudah direfaktor ke **Feature-First** (`lib/core/` + `lib/features/*`) | Fondasi sangat baik; tinggal menambahkan layer `domain/` dan `data/repositories/` per fitur. |
| **Arsitektur Folder** | Sudah direfaktor ke **Feature-First** (`lib/core/` + `lib/features/*`) | Fondasi sangat baik; tinggal menambahkan layer `domain/` dan `data/repositories/` + `data/datasources/` per fitur. |
| **State Management** | `provider: ^6.1.1` (sudah migrasi dari `GetX`) | `knowledge.md` perlu disinkronkan; lanjutkan dengan `Provider` + Repository pattern agar konsisten. |
| **Routing** | `AppRouter` (`onGenerateRoute` dengan `MaterialPageRoute`) | Siap di-upgrade ke `go_router` untuk Auth Guard, Onboarding Guard, dan Deep Linking (notifikasi/clan). |
| **Routing** | `AppRouter` (`onGenerateRoute` dengan `MaterialPageRoute`) | Upgrade ke `go_router` untuk Auth Guard, Onboarding Guard, dan Deep Linking (notifikasi/clan). |
| **Aset Karakter** | `char_1.svg` (laki-laki) & `char_2.svg` (perempuan) sudah tersedia | Siap dipakai untuk pemilihan gender & karakter; arsitektur asset dibuat modular untuk ekspansi shop. |
| **Backend & Persistence** | ❌ Belum ada (semua data masih hardcoded di widget) | Perlu integrasi Local DB (offline-first) + Cloud Backend (Supabase). |
| **Backend & Persistence** | ❌ Belum ada (semua data masih hardcoded di widget) | Perlu integrasi Local DB (`Drift`) + Custom Backend (`Bun` + `Hono` + `Drizzle` + `PostgreSQL` + `Redis`). |
| **Temuan UI/Bug Minor** | 1. `DiagnoseDetailPage` masih berisi placeholder `"Testis"`<br>2. `MilestoneStreak` tertulis `"356 Hari"` (seharusnya `365 Hari`)<br>3. `CharacterStats` memakai `SizedBox(width: width * 0.23)` untuk label `Nyawa`/`Exp`/`Gem` (rentan overflow)<br>4. `SignInPage` memiliki 3 field (`Username`, `Email`, `Password`) | Wajib diperbaiki bersamaan dengan implementasi mekanik inti pada Fase 1. |

---

## 2. Alur Sistem Keseluruhan (End-to-End System Flow)

### 2.1 Arsitektur Tingkat Tinggi (High-Level System Architecture)

```mermaid
flowchart TB
    subgraph Client["📱 Flutter Mobile App (Android & iOS)"]
        UI["Presentation Layer\n(Pages, Widgets, Animations)"]
        SM["State Management\n(Provider / ChangeNotifier)"]
        REPO["Repository Layer\n(Offline-First Sync Engine)"]
        LOCAL["Local Storage\n(Drift SQLite + Secure Storage)"]
        LNOTIF["Local Notification Engine\n(Timezone-aware Reminders)"]
    end

    subgraph Cloud["☁️ Backend Infrastructure (Supabase)"]
        AUTH["Supabase Auth\n(Email/Pass + Google OAuth)"]
        PG["PostgreSQL + RLS\n(Core Tables & RPC Functions)"]
        RT["Supabase Realtime\n(Clan Chat & Boss HP Live)"]
        EDGE["Edge Functions\n(Boss Calc, Anti-Cheat, Moderation)"]
        CRON["pg_cron Scheduler\n(Weekly Boss Reset, Daily Cleanup)"]
    subgraph VPS["🖥️ Custom Backend (Docker on VPS)"]
        CADDY["Caddy Reverse Proxy\n(Auto HTTPS / TLS + Gzip)"]
        API["Bun + Hono REST API\n(Auth JWT, Game Engine, Zod Validation)"]
        WS["Bun Native WebSocket Server\n(Clan Chat & Live Boss HP)"]
        CRON["Internal Cron Worker (Croner)\n(Weekly Boss Reset, Chat Pruning)"]
        PG["PostgreSQL 16\n(Drizzle ORM — Core Relational DB)"]
        REDIS["Redis 7\n(Rate Limit, Cache, WS Pub/Sub)"]
    end

    subgraph ThirdParty["🔌 Third-Party Services"]
        FCM["Firebase Cloud Messaging\n(Push Notifications)"]
        RC["RevenueCat\n(IAP & Subscription Verification)"]
        R2["Cloudflare R2 CDN\n(Dynamic Shop/Character Assets)"]
        SENTRY["Sentry + PostHog\n(Crash & Retention Analytics)"]
        RESEND["Resend (Transactional Email)\n(Verifikasi & Reset Password)"]
        RC["RevenueCat\n(IAP & Subscription Webhook)"]
        R2["Cloudflare R2 CDN\n(Shop Assets & Daily DB Backup)"]
        SENTRY["Sentry\n(Mobile & Backend Crash Tracking)"]
    end

    UI <--> SM
    SM <--> REPO
    REPO <--> LOCAL
    REPO <--> AUTH
    REPO <--> PG
    REPO <--> RT
    PG <--> EDGE
    REPO <-->|HTTPS REST via Dio| CADDY
    REPO <-->|WSS WebSocket| CADDY
    CADDY <--> API
    CADDY <--> WS
    API <--> PG
    API <--> REDIS
    WS <--> REDIS
    WS <--> PG
    CRON --> PG
    EDGE --> FCM
    API --> FCM
    API --> RESEND
    FCM --> Client
    Client --> RC
    RC --> EDGE
    RC -->|Webhook| CADDY
    Client --> R2
    CRON -->|Daily pg_dump| R2
    Client --> SENTRY
    API --> SENTRY
    SM --> LNOTIF
```

### 2.2 Alur Navigasi & Siklus Hidup Pengguna (User Lifecycle Flow)

```mermaid
flowchart TD
    A["Splash Screen\n(Cek Token & Local Cache)"] --> B{"Sudah Login?"}
    A["Splash Screen\n(Cek JWT di Secure Storage & Local Cache)"] --> B{"Token Valid / Refresh OK?"}
    B -- Tidak --> C{"Pernah Lihat\nOnboarding?"}
    C -- Tidak --> D["Onboarding 3 Halaman"] --> E["Auth Screen\n(Sign In / Sign Up / Google)"]
    C -- Ya --> E
    B -- Ya --> F{"is_onboarded\n== true?"}
    E --> F
    F -- Tidak --> G1["Diagnose 1:\nDisplay Name + Rekomendasi"]
    G1 --> G2["Diagnose 2:\nGender Karakter (Biru / Pink)"]
    G2 --> G3["Diagnose 3:\nPilih Avatar (char_1 / char_2)"]
    G3 --> G4["Diagnose 4:\nAlasan Kuat (Multi-Select)\n→ Kalkulasi Severity Score"]
    G4 --> H["Main Screen (Bottom Navigation)"]
    F -- Ya --> H

    H --> H1["🏠 Home\n(Stats, Streak, Set Goals/Relapse,\nMilestone, Riwayat, Objektif)"]
    H --> H2["⚔️ Challenge\n(Tab Habits & Tab Rutinitas)"]
    H --> H3["🛡️ Clans (Center FAB)\n(Join/Create, Chat, Weekly Boss)"]
    H --> H3["🛡️ Clans (Center FAB)\n(Join/Create, Chat WS, Weekly Boss)"]
    H --> H4["💬 Community\n(Text-First Feed: Terbaru, Populer, Simpan)"]
    H --> H5["👤 Profile\n(Stats Total, Milestone, Objektif, Settings)"]
    H1 --> H6["🛒 Shop & 🔔 Notifikasi\n(AppBar Actions)"]
```

### 2.3 Prinsip Kerja Sistem (Core System Rules)
1. **Offline-First untuk Solo Recovery:** Timer streak, checklist rutinitas, dan log habit tetap bisa dipakai tanpa internet. Perubahan disimpan ke SQLite (`Drift`) dengan status `pending_sync` lalu disinkronkan otomatis saat online.
2. **Server-Authoritative untuk Ekonomi & Kompetisi:** Kalkulasi final EXP, Level Up, Coin, Gem, pembelian Shop, dan Boss Rush Damage divalidasi oleh PostgreSQL RPC / Edge Function agar tidak bisa dicurangi melalui manipulasi jam perangkat atau memory tampering.
3. **Timezone-Aware Time Calculation:** Waktu streak disimpan dalam UTC (`TIMESTAMPTZ`), sedangkan pergantian hari (00:00–23:59) dan reset habit harian dihitung mengikuti timezone perangkat pengguna (`iana_timezone`, misal `Asia/Jakarta`).
1. **Offline-First untuk Solo Recovery:** Timer streak, checklist rutinitas, dan log habit tetap bisa dipakai tanpa internet. Perubahan disimpan ke SQLite (`Drift`) dengan flag `pending_sync` lalu disinkronkan otomatis saat online melalui endpoint batch sync.
2. **Server-Authoritative untuk Ekonomi & Kompetisi:** Kalkulasi final EXP, Level Up, Coin, Gem, pembelian Shop, dan Boss Rush Damage dieksekusi di dalam **PostgreSQL Transaction** pada API Hono agar kebal dari manipulasi jam perangkat atau *race condition* (double-claim).
3. **Timezone-Aware Time Calculation:** Semua timestamp di database disimpan dalam UTC (`TIMESTAMPTZ`), sedangkan pergantian hari (00:00–23:59) dan reset habit harian dihitung mengikuti `iana_timezone` pengguna (misal `Asia/Jakarta`).

---

## 3. Alur Data & Skema Database (Data Flow & Schema)

### 3.1 Alur Data (Unidirectional Data Flow)

```mermaid
sequenceDiagram
    participant U as User (UI)
    participant P as Provider
    participant R as Repository
    participant DB as Local DB (Drift)
    participant API as Supabase (PG RPC)
    participant API as Hono API (Bun)
    participant PG as PostgreSQL + Redis

    U->>P: Tap "+" pada Habit Card
    P->>R: logHabitAction(habitId, action: +1)
    R->>DB: Simpan log lokal (optimistic UI) & update stats lokal
    DB-->>P: Emit stream state baru (EXP+, Coin+)
    P-->>U: Animasi reward instan (<50ms)
    R->>API: RPC complete_habit(habitId, clientTimestamp)
    API->>API: Validasi rate-limit, hitung reward, cek level-up
    API-->>R: Return authoritative stats (hp, exp, level, coin, gem)
    R->>API: POST /v1/habits/:id/log (JWT Bearer + idempotencyKey)
    API->>PG: Cek Redis rate-limit + TX insert habit_log & update user_stats
    PG-->>API: Return authoritative stats (hp, exp, level, coin, gem)
    API-->>R: 200 OK { stats, leveledUp, unlockedMilestones }
    R->>DB: Reconcile data lokal dengan server
```

### 3.2 Skema Database Relasional (PostgreSQL / Supabase)
### 3.2 Skema Database Relasional (PostgreSQL 16 + Drizzle ORM)

#### A. User, Profil & Diagnose
#### A. Auth, User, Profil & Diagnose
| Tabel | Kolom Utama | Keterangan |
|---|---|---|
| `profiles` | `id (UUID PK -> auth.users)`, `display_name`, `gender ('male'\|'female')`, `character_id`, `equipped_costume_id`, `equipped_pet_id`, `timezone`, `is_onboarded (BOOL)`, `is_premium (BOOL)`, `created_at` | Identitas publik & preferensi karakter pengguna. |
| `users` | `id (UUID PK)`, `email (UNIQUE)`, `password_hash (TEXT NULL)`, `auth_provider ('email'\|'google'\|'apple')`, `provider_id (TEXT NULL)`, `email_verified_at (TIMESTAMPTZ NULL)`, `fcm_token (TEXT NULL)`, `created_at`, `deleted_at (TIMESTAMPTZ NULL)` | Tabel autentikasi inti (password di-hash dengan `Bun.password` / Argon2id). |
| `refresh_tokens` | `id (UUID PK)`, `user_id (FK -> users)`, `token_hash (TEXT UNIQUE)`, `device_info`, `expires_at`, `revoked_at` | Mendukung refresh token rotation & logout per perangkat. |
| `profiles` | `user_id (UUID PK/FK -> users)`, `display_name`, `gender ('male'\|'female')`, `character_id`, `equipped_costume_id`, `equipped_pet_id`, `timezone`, `is_onboarded (BOOL)`, `is_premium (BOOL)`, `updated_at` | Identitas publik & preferensi karakter pengguna. |
| `user_diagnose` | `user_id (PK/FK)`, `selected_reasons (TEXT[])`, `severity_score (INT)`, `severity_level ('mild'\|'moderate'\|'severe')`, `recommended_goal_days (INT)`, `created_at` | Hasil kuisioner "Alasan Kuat" untuk personalisasi awal. |
| `user_stats` | `user_id (PK/FK)`, `hp (INT, max 100)`, `max_hp (INT, default 100)`, `level (INT, default 1)`, `exp (INT)`, `exp_to_next_level (INT)`, `coin (INT)`, `gem (INT)`, `longest_streak_seconds (BIGINT)`, `total_relapses (INT)`, `updated_at` | Sumber kebenaran (source of truth) stat RPG pemain. |

#### B. Streak, Goals, Milestone & Riwayat
| Tabel | Kolom Utama | Keterangan |
|---|---|---|
| `streak_sessions` | `id (UUID PK)`, `user_id (FK)`, `status ('active'\|'completed'\|'relapsed')`, `target_days (INT NULL)`, `note (TEXT)`, `started_at (TIMESTAMPTZ)`, `ended_at (TIMESTAMPTZ NULL)`, `duration_seconds (BIGINT)`, `reward_exp (INT)`, `reward_coin (INT)`, `badge_earned_id (TEXT NULL)` | Menyimpan sesi berjalan (`status = 'active'`, maksimal 1 per user) dan sekaligus menjadi **Riwayat Perjalanan** saat selesai/relapse. |
| `streak_sessions` | `id (UUID PK)`, `user_id (FK)`, `status ('active'\|'completed'\|'relapsed')`, `target_days (INT NULL)`, `note (TEXT)`, `started_at (TIMESTAMPTZ)`, `ended_at (TIMESTAMPTZ NULL)`, `duration_seconds (BIGINT)`, `reward_exp (INT)`, `reward_coin (INT)`, `badge_earned_id (TEXT NULL)` | Partial unique index `WHERE status = 'active'` menjamin max 1 sesi aktif per user; sesi selesai/relapse otomatis menjadi **Riwayat Perjalanan**. |
| `milestones` | `id (TEXT PK)`, `title`, `required_days (INT)`, `badge_asset`, `reward_coin (INT)`, `reward_gem (INT)`, `boss_damage_multiplier (NUMERIC)` | Master data milestone: `3` (Warrior), `7` (Prodigy), `30` (Virtuoso), `90` (Supreme), `120` (Godlike), `365` (Ascendant). |
| `user_milestones` | `user_id (FK)`, `milestone_id (FK)`, `unlocked_at (TIMESTAMPTZ)` | Composite PK `(user_id, milestone_id)`. Default kosong (`0` unlocked). |

#### C. Challenge (Habits & Rutinitas) & Misi Objektif
#### C. Challenge (Habits & Rutinitas) & Konfigurasi Game
| Tabel | Kolom Utama | Keterangan |
|---|---|---|
| `habits` | `id (UUID PK)`, `user_id (FK)`, `title`, `notes`, `type ('positive'\|'negative'\|'both')`, `difficulty ('aman'\|'lumayan'\|'susah'\|'berani')`, `reset_period ('daily'\|'weekly'\|'monthly')`, `positive_count (INT)`, `negative_count (INT)`, `is_archived (BOOL)`, `created_at` | Daftar kebiasaan baik/buruk milik user. |
| `habit_logs` | `id (UUID PK)`, `habit_id (FK)`, `user_id (FK)`, `action ('positive'\|'negative')`, `exp_delta (INT)`, `coin_delta (INT)`, `hp_delta (INT)`, `logged_at (TIMESTAMPTZ)` | Log setiap klik `+` atau `-` untuk analitik, anti-spam, dan kalkulasi Clan Boss damage. |
| `habit_logs` | `id (UUID PK)`, `habit_id (FK)`, `user_id (FK)`, `action ('positive'\|'negative')`, `exp_delta (INT)`, `coin_delta (INT)`, `hp_delta (INT)`, `idempotency_key (TEXT UNIQUE)`, `logged_at (TIMESTAMPTZ)` | `idempotency_key` mencegah duplikasi log saat sinkronisasi offline-first. |
| `routines` | `id (UUID PK)`, `user_id (FK)`, `title`, `notes`, `difficulty ('aman'\|'lumayan'\|'susah'\|'berani')`, `schedule_type ('daily'\|'weekly'\|'monthly')`, `checklist_items (JSONB)`, `is_archived (BOOL)`, `created_at` | `checklist_items`: array `[{"id", "label", "is_done"}]`. |
| `routine_logs` | `id (UUID PK)`, `routine_id (FK)`, `user_id (FK)`, `period_key (TEXT, e.g. '2026-11-26')`, `completed_items (INT)`, `total_items (INT)`, `is_completed (BOOL)`, `exp_earned (INT)`, `coin_earned (INT)` | Unique `(routine_id, period_key)` agar tidak bisa double-claim di hari yang sama. |
| `game_config` | `key (TEXT PK)`, `value (JSONB)` | Konfigurasi dinamis reward/punishment per tingkat kesulitan, formula level, dan buff pet (bisa di-tuning tanpa rilis ulang aplikasi). |
| `routine_logs` | `id (UUID PK)`, `routine_id (FK)`, `user_id (FK)`, `period_key (TEXT, e.g. '2026-11-26')`, `completed_items (INT)`, `total_items (INT)`, `is_completed (BOOL)`, `exp_earned (INT)`, `coin_earned (INT)` | Unique `(routine_id, period_key)` agar tidak bisa double-claim di periode yang sama. |
| `game_config` | `key (TEXT PK)`, `value (JSONB)` | Di-cache di Redis (TTL 10 menit); menyimpan tabel reward/punishment, formula level, dan buff pet agar bisa di-tuning tanpa update aplikasi. |

#### D. Clans & Weekly Boss (Fase 2)
| Tabel | Kolom Utama | Keterangan |
|---|---|---|
| `clans` | `id (UUID PK)`, `name (UNIQUE)`, `description`, `icon_id`, `leader_id (FK)`, `max_members (INT, default 25)`, `member_count (INT)`, `is_public (BOOL)`, `created_at` | Data guild/clan. |
| `clan_members` | `clan_id (FK)`, `user_id (FK UNIQUE)`, `role ('leader'\|'officer'\|'member')`, `joined_at` | 1 user hanya bisa tergabung di 1 clan. |
| `clan_messages` | `id (BIGSERIAL PK)`, `clan_id (FK)`, `user_id (FK)`, `content (TEXT, max 500 char)`, `created_at` | Disiarkan via Supabase Realtime; retensi pesan otomatis dibersihkan >30 hari via `pg_cron` untuk hemat storage. |
| `clan_messages` | `id (BIGSERIAL PK)`, `clan_id (FK)`, `user_id (FK)`, `content (TEXT, max 500 char)`, `created_at` | Disiarkan via Bun WebSocket + Redis Pub/Sub; otomatis dibersihkan >30 hari oleh Croner job. |
| `clan_boss_events` | `id (UUID PK)`, `clan_id (FK)`, `week_key (TEXT, e.g. '2026-W48')`, `boss_name`, `max_hp (INT)`, `current_hp (INT)`, `status ('active'\|'defeated'\|'expired')`, `starts_at`, `ends_at` | Event mingguan Boss Rush per clan. |
| `clan_boss_attacks` | `id (UUID PK)`, `boss_event_id (FK)`, `user_id (FK)`, `attack_date (DATE)`, `damage_dealt (INT)`, `breakdown (JSONB)`, `created_at` | Unique `(boss_event_id, user_id, attack_date)` → menjamin aturan **1x serang per hari per anggota**. |

#### E. Community, Shop & Notifikasi (Fase 2–3)
| Tabel | Kolom Utama | Keterangan |
|---|---|---|
| `community_posts` | `id (UUID PK)`, `user_id (FK)`, `category ('curhat'\|'tips'\|'victory')`, `content (TEXT, max 500 char)`, `like_count (INT)`, `comment_count (INT)`, `report_count (INT)`, `is_hidden (BOOL)`, `created_at` | Text-first micro-feed hemat biaya & bebas trigger gambar NSFW. |
| `community_interactions` | `community_likes (post_id, user_id)`, `community_bookmarks (post_id, user_id)`, `community_comments (id, post_id, user_id, content, created_at)` | Interaksi sosial dengan cursor pagination. |
| `shop_items` | `id (TEXT PK)`, `category ('character'\|'costume'\|'cosmetic'\|'pet')`, `name`, `asset_url`, `price_coin (INT NULL)`, `price_gem (INT NULL)`, `buff_config (JSONB NULL)`, `is_active (BOOL)` | Katalog item shop termasuk skema buff pet (`{"type":"hp_heal","value":5}`). |
| `user_inventory` | `user_id (FK)`, `item_id (FK)`, `acquired_at`, `is_equipped (BOOL)` | Kepemilikan item user. |
| `notifications` | `id (UUID PK)`, `user_id (FK)`, `type`, `title`, `body`, `payload (JSONB)`, `is_read (BOOL)`, `created_at` | Inbox notifikasi in-app. |

---

## 4. Alur Bisnis & Strategi Monetisasi (Business Flow)
## 4. Arsitektur Custom Backend (`Bun` + `Hono` + `Drizzle`)

### 4.1 Core Retention Loop (Gamification Flywheel)
### 4.1 Struktur Folder Backend (`freeme-api/`)
```text
freeme-api/
├── src/
│   ├── index.ts                 # Entry point Bun.serve() (HTTP Hono + Native WebSocket)
│   ├── config/                  # Env validation (Zod), DB pool, Redis client, FCM init
│   ├── db/
│   │   ├── schema/              # Drizzle table schemas per domain
│   │   ├── migrations/          # SQL migration files (drizzle-kit)
│   │   └── seed.ts              # Master milestones, game_config, starter shop items
│   ├── middlewares/             # JWT auth guard, Redis rate-limiter, error handler, logger
│   ├── modules/
│   │   ├── auth/                # Register, Login, Google/Apple OAuth, Refresh, Logout
│   │   ├── diagnose/            # Submit 4-step onboarding & severity calculator
│   │   ├── home/                # Dashboard summary, stats, streaks, milestones, history
│   │   ├── challenges/          # Habits CRUD + log (+ / -), Routines CRUD + checklist
│   │   ├── clans/               # Clan CRUD, join/leave, messages, Weekly Boss Rush
│   │   ├── community/           # Text feed, cursor pagination, likes, comments, report
│   │   ├── shop/                # Catalog, atomic purchase, equip item/pet
│   │   └── notifications/       # Inbox, mark read, FCM token register
│   ├── ws/                      # Bun WebSocket handler (auth handshake, clan rooms, Redis Pub/Sub)
│   └── jobs/                    # Croner jobs (Weekly Boss spawn/close, chat pruning, DB backup)
├── docker-compose.yml           # App (Bun) + PostgreSQL 16 + Redis 7 + Caddy
├── Dockerfile                   # Multi-stage oven/bun:1-alpine image
└── Caddyfile                    # Auto HTTPS/TLS untuk api.freeme.app
```

### 4.2 Kontrak API Inti (REST & WebSocket)
| Modul | Endpoint / Event | Fungsi Utama |
|---|---|---|
| **Auth** | `POST /v1/auth/register`, `/login`, `/google`, `/refresh`, `/logout`, `/forgot-password` | Autentikasi & rotasi JWT (Access 15 menit, Refresh 30 hari). |
| **Diagnose** | `POST /v1/diagnose/complete` | Simpan display name, gender, character, alasan kuat → hitung severity & inisialisasi `user_stats`. |
| **Home & Streak** | `GET /v1/home/summary`<br>`POST /v1/streaks/start`<br>`POST /v1/streaks/relapse`<br>`GET /v1/streaks/history` | Ambil stats/streak aktif/milestone/history; mulai goal; eksekusi relapse & punishment HP. |
| **Challenge** | `GET/POST/PATCH/DELETE /v1/habits`<br>`POST /v1/habits/:id/log`<br>`GET/POST/PATCH/DELETE /v1/routines`<br>`POST /v1/routines/:id/check` | Kelola habit & rutinitas; eksekusi `+`/`-` habit dan checklist rutinitas secara atomik. |
| **Clans & Boss** | `GET/POST /v1/clans`, `POST /v1/clans/:id/join`<br>`GET /v1/clans/:id/boss`<br>`POST /v1/clans/:id/boss/attack`<br>`WSS /ws/clans/:id?token=...` | Manajemen clan, serangan Weekly Boss 1x/hari, dan realtime chat + live update HP Boss. |
| **Community** | `GET /v1/community/posts?tab=latest\|popular\|saved&cursor=...`<br>`POST /v1/community/posts`, `/:id/like`, `/:id/bookmark`, `/:id/report` | Feed teks hemat bandwidth dengan filter auto-moderasi & cursor pagination. |
| **Shop & Profile** | `GET /v1/shop/items`, `POST /v1/shop/purchase`, `POST /v1/inventory/equip`<br>`GET /v1/profile/stats`, `DELETE /v1/account` | Transaksi ekonomi atomik, equip karakter/pet, dan penghapusan akun (Store Compliance). |
| **Webhook** | `POST /v1/webhooks/revenuecat` | Sinkronisasi otomatis status `Freeme+` & penambahan `Gem` dari IAP. |

### 4.3 Keamanan & Production Hardening
- **Password Hashing:** `Bun.password.hash()` (Argon2id bawaan Bun, tanpa dependency native tambahan).
- **Rate Limiting:** Sliding-window di Redis (contoh: Auth max 10 req/menit/IP, Habit log max 30 req/menit/user, Community post max 3 post/hari/user).
- **Idempotency & Anti-Double-Spend:** Endpoint transaksi (`habit/log`, `shop/purchase`, `boss/attack`) memakai `SELECT ... FOR UPDATE` dalam PostgreSQL transaction + `idempotency_key`.
- **Automated Backup:** Cron harian menjalankan `pg_dump | gzip` dan mengunggah ke bucket **Cloudflare R2** (retensi 14 hari).

---

## 5. Alur Bisnis & Strategi Monetisasi (Business Flow)

### 5.1 Core Retention Loop (Gamification Flywheel)
```
[Trigger] Notifikasi harian / jam rawan relapse / Clan Boss spawn
    ↓
[Action]  Pertahankan Streak + Checklist Rutinitas + Klik (+) Habit Baik
    ↓
[Reward]  +EXP (Level Up) + Coin + Gem + Milestone Badge + Boss Damage
    ↓
[Invest]  Beli Karakter/Kostum/Pet di Shop + Bangun Reputasi di Clan & Profile
    ↓ (Meningkatkan komitmen psikologis agar tidak Relapse)
```

### 4.2 Personalisasi Berbasis "Alasan Kuat" (Addiction Severity Profiling)
Pemilihan **multi-select** pada halaman *Alasan Kuat* bukan sekadar formalitas, melainkan mesin personalisasi:
### 5.2 Personalisasi Berbasis "Alasan Kuat" (Addiction Severity Profiling)
Pemilihan **multi-select** pada halaman *Alasan Kuat* menentukan profil awal pengguna:
- **1–2 Alasan dipilih → Tier Ringan (`mild`):** Rekomendasi target goal awal `7 Hari`, starter pack 2 habit dasar.
- **3–4 Alasan dipilih → Tier Sedang (`moderate`):** Rekomendasi target goal awal `14 Hari`, starter pack 3 habit + pengingat malam (21:00).
- **5+ Alasan dipilih → Tier Berat (`severe`):** Rekomendasi target goal awal `3 Hari` (micro-win agar tidak mudah menyerah), starter pack 3 habit pemblokir pemicu + pengingat ekstra pada jam rawan.

### 4.3 Model Monetisasi Etis (Ethical Freemium)
Karena Freeme adalah aplikasi kesehatan mental & pemulihan kecanduan, **fitur inti recovery tidak boleh dikunci di balik paywall (no pay-to-win)**:
### 5.3 Model Monetisasi Etis (Ethical Freemium)
Karena Freeme adalah aplikasi kesehatan mental & pemulihan kecanduan, **fitur inti recovery tidak dikunci di balik paywall (no pay-to-win)**:

| Tier / Sumber | Fitur yang Ditawarkan | Harga Referensi (ID) |
|---|---|---|
| **Free Tier (Selamanya Gratis)** | Streak Counter, Set Goals & Relapse, hingga 5 Habits & 5 Rutinitas aktif, Milestone Streak, Join Clan & Boss Rush, Community Feed. | Rp 0 |
| **Freeme+ (Subscription)** | Unlimited Habits & Rutinitas, Analitik Pola Relapse (jam/hari rawan), 1x *Streak Shield* / bulan (proteksi jika lupa check-in rutinitas), Exclusive Cosmetics/Pet slot, Badge Supporter. | Rp 29.000/bulan atau Rp 249.000/tahun |
| **Gem Packs (IAP Kosmetik)** | Pembelian **Gem** untuk membuka Karakter baru, Kostum, Frame Profil, dan Pet (Coin tetap 100% didapat dari bermain; Gem juga bisa didapat gratis dari Milestone Streak). | Rp 15.000 – Rp 149.000 |
| **Rewarded Ads (Opsional Free Tier)** | Hanya opsional (misal tonton 1 iklan untuk *HP Recovery Potion* saat HP rendah). **Dilarang** memasang banner/interstitial ads yang mengganggu fokus atau berisiko menampilkan iklan tidak pantas (NSFW). | AdMob (filter kategori ketat) |
| **Freeme+ (Subscription)** | Unlimited Habits & Rutinitas, Analitik Pola Relapse (jam/hari rawan), 1x *Streak Shield* / bulan, Exclusive Cosmetics/Pet slot, Badge Supporter. | Rp 29.000/bulan atau Rp 249.000/tahun |
| **Gem Packs (IAP Kosmetik)** | Pembelian **Gem** untuk membuka Karakter baru, Kostum, Frame Profil, dan Pet (Coin 100% dari gameplay; Gem juga bisa didapat gratis dari Milestone). | Rp 15.000 – Rp 149.000 |
| **Rewarded Ads (Opsional Free Tier)** | Hanya opsional (misal tonton 1 iklan untuk *HP Recovery Potion* saat HP rendah). **Dilarang** memasang banner/interstitial ads yang berisiko menampilkan konten tidak pantas. | AdMob (filter kategori ketat) |

---

## 5. Spesifikasi Mekanik Fitur Lengkap (Detailed Feature Mechanics)
## 6. Spesifikasi Mekanik Fitur Lengkap (Detailed Feature Mechanics)

### 5.1 Autentikasi (Sign In & Sign Up)
### 6.1 Autentikasi (Sign In & Sign Up)
- **Metode Login:** Email + Password dan **Google Sign-In** (wajib tambah **Sign in with Apple** saat rilis ke App Store iOS).
- **Perbaikan Form `SignInPage`:** Hapus field `Username` (cukup `Alamat Email` + `Kata Sandi` + tombol `Lupa Kata Sandi?`).
- **Session Management:** Access & Refresh token disimpan di `flutter_secure_storage`. Auto-refresh session saat splash screen.
- **Routing Guard:**
- **Session Management:** Access & Refresh token disimpan di `flutter_secure_storage`. Interceptor `Dio` otomatis me-refresh token ketika menerima HTTP `401`.
- **Routing Guard (`go_router`):**
  - User baru (Sign Up) → `is_onboarded = false` → diarahkan ke `DiagnoseNamePage`.
  - User lama (Sign In) dengan `is_onboarded = true` → langsung ke `MainPage`.

### 5.2 Onboarding Diagnose (4 Langkah)
### 6.2 Onboarding Diagnose (4 Langkah)
1. **Step 1 — Input Display Name (`DiagnoseNamePage`):**
   - `TextField` terhubung dengan `TextEditingController`.
   - Chip rekomendasi nama (`Shadow Hunter`, `Gilgamesh`, `Kusabimaru`, `Voyager 2`, `This Flamingo`, `Lunar Eclipse`, `Mystic Breau`, `Emerald Enforcer 3`, `C_Tyz`) dibuat interaktif (`InkWell`/`GestureDetector`).
   - Saat chip diklik: teks langsung masuk ke `TextField` + chip aktif mendapat highlight border `primaryPastelOrange`.
   - Validasi: tidak boleh kosong, panjang 3–20 karakter, tombol Next non-aktif jika invalid.
   - Validasi: tidak boleh kosong, panjang 3–20 karakter.
2. **Step 2 — Pilih Jenis Karakter / Gender (`DiagnoseAvatarPage`):**
   - Pilihan `Laki-laki` dan `Perempuan`.
   - **Visual Feedback saat dipilih:**
     - `Laki-laki` → border & glow/fill aksen **Biru** (`AppColors.secondaryCyanCornflower` / `gradientCrayolaBlue`).
     - `Perempuan` → border & glow/fill aksen **Pink** (`AppColors.negativeFieryRose` / `gradientAwesomePurple`).
   - Pilihan gender ini disimpan di `DiagnoseProvider` dan langsung menentukan daftar karakter pada Step 3.
   - Pilihan gender disimpan di `DiagnoseProvider` dan langsung menentukan daftar karakter pada Step 3.
3. **Step 3 — Pilih Karakter (`DiagnoseInfoPage`):**
   - Filter daftar karakter berdasarkan gender dari Step 2:
     - `male` → menampilkan `assets/images/character/char_1.svg` (slot lainnya disiapkan sebagai *Coming Soon / Locked* agar grid 3×2 tetap rapi).
     - `male` → menampilkan `assets/images/character/char_1.svg` (slot lainnya *Coming Soon / Locked*).
     - `female` → menampilkan `assets/images/character/char_2.svg`.
   - Preview besar di atas otomatis merender SVG karakter yang sedang dipilih.
4. **Step 4 — Alasan Kuat (`DiagnoseDetailPage`):**
   - Ganti teks placeholder `"Testis"` dengan 8 opsi alasan nyata:
     1. *Kesehatan Mental*
     2. *Fokus Belajar / Kerja*
     3. *Ibadah & Spiritual*
     4. *Kepercayaan Diri*
     5. *Energi & Fisik*
     6. *Hubungan & Keluarga*
     7. *Masa Depan Cerah*
     8. *Kendali Diri*
   - Ganti teks placeholder `"Testis"` dengan 8 opsi alasan nyata: *Kesehatan Mental*, *Fokus Belajar / Kerja*, *Ibadah & Spiritual*, *Kepercayaan Diri*, *Energi & Fisik*, *Hubungan & Keluarga*, *Masa Depan Cerah*, *Kendali Diri*.
   - Mendukung **multi-select** (minimal pilih 1 untuk lanjut).
   - Saat selesai, simpan seluruh data `DiagnoseProvider` ke tabel `profiles`, `user_diagnose`, dan inisialisasi `user_stats` (HP 100, Level 1, EXP 0, Coin 0, Gem 0), lalu set `is_onboarded = true` dan masuk ke `MainPage`.
   - Saat selesai, kirim `POST /v1/diagnose/complete` → server menyimpan `profiles`, `user_diagnose`, dan inisialisasi `user_stats` (HP 100, Level 1, EXP 0, Coin 0, Gem 0), lalu masuk ke `MainPage`.

### 5.3 Home Screen & Mekanik Inti RPG
### 6.3 Home Screen & Mekanik Inti RPG
1. **Header Character Stats (`CharacterStats`):**
   - Menampilkan avatar karakter sesuai `profiles.character_id` (`char_1.svg` / `char_2.svg`).
   - 3 Bar Stat dinamis:
     - **Nyawa (HP):** `currentHp / maxHp` (default `100/100`), warna `negativeFieryRose`.
     - **EXP:** `currentExp / expToNextLevel`, warna `primaryPastelOrange`.
     - **Gem:** jumlah Gem (atau progress menuju bonus), warna `secondaryCyanCornflower`.
   - **Perbaikan Layout Wajib:** Label teks `Nyawa`, `Exp`, dan `Gem` wajib menggunakan `Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, ...)` di dalam `Expanded` agar selalu **rata kanan di ujung bar** secara responsif di semua ukuran layar.
     - **Gem:** jumlah Gem, warna `secondaryCyanCornflower`.
   - **Perbaikan Layout Wajib:** Label teks `Nyawa`, `Exp`, dan `Gem` wajib menggunakan `Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, ...)` di dalam `Expanded` agar selalu **rata kanan di ujung bar** secara responsif.
   - Di bawahnya: `Level X` (kiri) dan ikon koin + jumlah `Coin` (kanan).
2. **Circular Progress Bar (Animasi Siklus 24 Jam):**
   - Menghitung progres hari berjalan secara presisi dari jam lokal (`00:00:00` s/d `23:59:59`, total `86.400` detik):
     $$\text{percent} = \frac{\text{secondsElapsedToday}}{86400}$$
   - Pukul `00:01` → bar terisi tipis (~0.07%); pukul `23:59` → bar hampir penuh (~99.93%) dengan warna **kuning** (`AppColors.primaryPastelOrange`) sama seperti teks angka di tengah.
   - Ketika melewati `00:00` (pergantian hari / bar penuh 100%): counter hari bertambah (`0 → 1`, dst.), bar reset mulus ke `0%`, dan sistem otomatis mengecek **Milestone Streak** & **Goal Completion**.
   - *Catatan Implementasi:* Jika user baru mulai `Set Goals` di tengah hari (misal jam 14:00), hari ke-0 tetap berjalan mengikuti siklus 24 jam (opsi alternatif: rolling 24 jam dari `started_at`; namun sesuai spesifikasi 00:01–23:59, kita gunakan **wall-clock daily cycle** lokal agar sinkron dengan reset harian).
   - Ketika melewati `00:00` (bar penuh 100%): counter hari bertambah (`0 → 1`, dst.), bar reset mulus ke `0%`, dan sistem otomatis mengecek **Milestone Streak** & **Goal Completion**.
3. **Counter Realtime ("Sedang Berjalan"):**
   - Format: `X Hari X Jam X Menit X Detik`.
   - Menggunakan `Timer.periodic(const Duration(seconds: 1))` yang menghitung selisih `DateTime.now().difference(activeSession.startedAt)` sehingga tetap akurat meski aplikasi ditutup/minimize.
   - Menggunakan `Timer.periodic(const Duration(seconds: 1))` dari selisih `DateTime.now().difference(activeSession.startedAt)` sehingga akurat meski aplikasi ditutup.
4. **State Machine `Set Goals` ↔ `Relapse`:**
   - **State `IDLE` (Belum ada Goal aktif):**
     - Teks tengah lingkaran: `0` + label `Hari`.
     - Tombol CTA: Gradient Biru (`gradientCrayolaBlue`), teks **"Set Goals"**.
     - Saat diklik → tampilkan popup dialog input **Target Hari** (angka integer, misal `10`) + **Catatan Petualangan**.
     - Saat diklik → popup input **Target Hari** (misal `10`) + **Catatan Petualangan**.
   - **State `ACTIVE` (Goal sedang berjalan):**
     - Teks tengah lingkaran berubah menjadi **`currentDays/targetDays`** (misal `0/10`, lalu `1/10`, dst.).
     - Teks tengah lingkaran berubah menjadi **`currentDays/targetDays`** (misal `0/10`).
     - Tombol CTA berubah warna menjadi **merah agak pink** (`AppColors.negativeFieryRose` / `gradientAwesomePurple`) dengan teks **"Relapse"**.
     - Saat **"Relapse"** diklik → tampilkan Dialog Konfirmasi (*"Yakin ingin reset? Jangan menyerah dulu!"* dengan opsi *Batal* atau *Ya, Saya Relapse*).
     - Jika dikonfirmasi:
       1. Sesi aktif ditutup (`status = 'relapsed'`, `ended_at = now`).
       2. Masuk ke daftar **Riwayat Perjalanan**.
       3. `total_relapses += 1`, update `longest_streak` jika durasi sesi ini lebih panjang.
       4. Eksekusi pengurangan HP (punishment).
       5. State kembali ke `IDLE` (tombol kembali biru **"Set Goals"**).
     - Saat **"Relapse"** diklik → Dialog Konfirmasi (*"Yakin ingin reset? Jangan menyerah dulu!"*) → jika dikonfirmasi: tutup sesi (`relapsed`), catat ke **Riwayat Perjalanan**, `total_relapses += 1`, update `longest_streak`, kurangi HP, tombol kembali biru **"Set Goals"**.
   - **State `COMPLETED` (`currentDays >= targetDays`):**
     - Tutup sesi sebagai `completed`, berikan bonus EXP + Coin + Gem, simpan ke **Riwayat Perjalanan**, tampilkan modal selebrasi, dan tawarkan Set Goal baru.
     - Tutup sesi sebagai `completed`, berikan bonus EXP + Coin + Gem, simpan ke **Riwayat Perjalanan**, tampilkan modal selebrasi, tawarkan Set Goal baru.
5. **Streak Terbanyak, Relapse, Milestone & Riwayat:**
   - **Streak Terbanyak:** `max(longest_streak_seconds, active_session_seconds)` ditampilkan dalam format `X Hari Y Jam`.
   - **Streak Terbanyak:** `max(longest_streak_seconds, active_session_seconds)` dalam format `X Hari Y Jam`.
   - **Relapse:** Menampilkan `total_relapses` (`X Kali`).
   - **Milestone Streak:** Horizontal list (`3, 7, 30, 90, 120, 365` hari). Default semua terkunci (`badge_0.png`). Terbuka otomatis saat hari tercapai dan langsung mengklaim reward + membuka tier badge berwarna (`badge_1.png` s/d `badge_6.png`).
   - **Riwayat Perjalanan:** Menampilkan sesi perjalanan terakhir (atau list penuh saat klik *Lihat Semua*): target hari, rentang waktu mulai–selesai, catatan petualangan, status (Berhasil/Relapse), dan hadiah yang diperoleh.
   - **Milestone Streak:** Horizontal list (`3, 7, 30, 90, 120, 365` hari). Default terkunci (`badge_0.png`). Terbuka otomatis saat hari tercapai dan mengklaim reward + badge berwarna (`badge_1.png` s/d `badge_6.png`).
   - **Riwayat Perjalanan:** Daftar sesi perjalanan terakhir (target, rentang waktu, catatan, status, dan hadiah).

### 5.4 Challenge (Habits & Rutinitas)
### 6.4 Challenge (Habits & Rutinitas)
1. **Tab Habits (Kebiasaan Baik / Buruk):**
   - **Form Tambah/Edit Habit:**
     - Judul Habits (wajib)
     - Catatan (opsional)
     - Jenis Habits: `Positif` / `Negatif` (atau keduanya)
     - Tingkat Kesulitan: `Aman` / `Lumayan` / `Susah` / `Berani`
     - Setel Ulang Penghitung: `Harian` / `Mingguan` / `Bulanan`
   - **Form Tambah/Edit Habit:** Judul, Catatan, Jenis (`Positif` / `Negatif` / keduanya), Tingkat Kesulitan (`Aman`, `Lumayan`, `Susah`, `Berani`), Setel Ulang Penghitung (`Harian`, `Mingguan`, `Bulanan`).
   - **Interaksi Card:**
     - Tombol **`+`** (kanan, hijau): User berhasil menjalankan habit positif / menahan habit buruk → **Reward (`+EXP`, `+Coin`)** + increment `positive_count`.
     - Tombol **`-`** (kiri, pink/merah): User gagal / melakukan habit buruk → **Punishment (`-HP`)** + increment `negative_count`.
     - Anti-abuse: Soft cap reward (misal maksimal 5x reward per habit per hari; klik ke-6+ tetap dicatat untuk tracking tapi tanpa EXP/Coin tambahan).
     - Tombol **`+`** (kanan, hijau): Berhasil → **Reward (`+EXP`, `+Coin`)** + increment `positive_count`.
     - Tombol **`-`** (kiri, pink/merah): Gagal / melakukan habit buruk → **Punishment (`-HP`)** + increment `negative_count`.
     - Anti-abuse: Soft cap reward maksimal 5x per habit per hari (divalidasi di Redis/PostgreSQL).
2. **Tab Rutinitas (Jadwal & Checklist):**
   - **Form Tambah/Edit Rutinitas:**
     - Judul Rutinitas, Catatan, Daftar Checklist (bisa tambah/hapus sub-item dinamis), Tingkat Kesulitan (`Aman` / `Lumayan` / `Susah` / `Berani`), Atur Jadwal (`Harian` / `Mingguan` / `Bulanan`).
   - **Interaksi Card:**
     - Checkbox di kiri + indikator progres di kanan (`completed / total`).
     - User mendapat reward (`+EXP`, `+Coin`) ketika mencentang checklist / menyelesaikan rutinitas.
     - **Aturan Khusus:** **TIDAK ADA pengurangan nyawa (HP)** pada tab Rutinitas meskipun terlewat/tidak dicentang.
3. **Konfigurasi Reward & Punishment (Placeholder-Ready):**
   - Setiap pemain mulai dengan **100 HP**.
   - Nilai akhir akan di-balancing kemudian melalui tabel `game_config` di server. Berikut **baseline awal** agar sistem dapat langsung diuji:
   - **Form Tambah/Edit Rutinitas:** Judul, Catatan, Daftar Checklist dinamis, Tingkat Kesulitan (`Aman` / `Lumayan` / `Susah` / `Berani`), Atur Jadwal (`Harian` / `Mingguan` / `Bulanan`).
   - **Interaksi Card:** Checkbox di kiri + indikator progres di kanan (`completed / total`). Reward (`+EXP`, `+Coin`) saat dicentang, **TIDAK ADA pengurangan nyawa (HP)** jika terlewat.
3. **Konfigurasi Reward & Punishment (Placeholder-Ready di `game_config`):**
   - Setiap pemain mulai dengan **100 HP**. Nilai final akan di-balancing kemudian melalui tabel `game_config` (baseline awal):

| Tingkat Kesulitan | Habit `+` / Rutinitas (EXP) | Habit `+` / Rutinitas (Coin) | Habit `-` (HP Penalty) |
|---|---|---|---|
| **Aman** | `+5 EXP` | `+2 Coin` | `-5 HP` |
| **Lumayan** | `+10 EXP` | `+5 Coin` | `-10 HP` |
| **Susah** | `+18 EXP` | `+10 Coin` | `-15 HP` |
| **Berani** | `+30 EXP` | `+18 Coin` | `-25 HP` |

   - **Aturan jika HP mencapai 0 (Healthy Game-Over Rule):** Karakter masuk status *"Kelelahan"* → HP otomatis pulih ke `100` dengan penalti ringan (misal kehilangan `15%` Coin saat ini atau turun 1 level jika Level > 1), **TANPA mereset Streak PMO** agar tidak memicu efek *what-the-hell* yang membuat user relapse betulan.
   - **Aturan jika HP mencapai 0 (Healthy Game-Over Rule):** Karakter masuk status *"Kelelahan"* → HP otomatis pulih ke `100` dengan penalti ringan (kehilangan `15%` Coin saat ini atau turun 1 level jika Level > 1), **TANPA mereset Streak PMO**.

### 5.5 Clans & Weekly Boss (Fase 2 — Arsitektur Disiapkan Sejak Awal)
- **Clan Management:** Create Clan, Browse & Join Public Clan (max 25 member agar hangat & hemat biaya Realtime), Clan Detail & Member Leaderboard.
- **Clan Chat:** Realtime messaging berbasis Supabase Realtime channel `clan:<clan_id>`. Text-only (max 500 karakter), auto-prune pesan >30 hari.
### 6.5 Clans & Weekly Boss (Fase 2)
- **Clan Management:** Create Clan, Browse & Join Public Clan (max 25 member), Clan Detail & Member Leaderboard.
- **Clan Chat:** Realtime berbasis **Bun Native WebSocket** (`WSS /ws/clans/:id`) + Redis Pub/Sub. Text-only (max 500 karakter), auto-prune pesan >30 hari.
- **Weekly Boss Rush (1x Serang / Hari):**
  - Setiap Senin 00:00 UTC, `pg_cron` men-spawn Boss baru dengan HP proporsional terhadap jumlah anggota clan.
  - Setiap anggota dapat menekan tombol **"Serang Boss"** maksimal **1x per hari**.
  - **Formula Damage (Dihitung di Server/Edge Function):**
  - Setiap Senin 00:00 UTC, Croner job men-spawn Boss baru dengan HP proporsional terhadap jumlah anggota clan.
  - Setiap anggota bisa menyerang **1x per hari**.
  - **Formula Damage (Server-Side):**
    $$\text{Total Damage} = (\text{Base} + \text{HabitBonus} + \text{RoutineBonus} + \text{StreakDayBonus}) \times \text{TierMultiplier}$$
    - `HabitBonus`: akumulasi klik `+` habit hari ini.
    - `RoutineBonus`: akumulasi rutinitas selesai hari ini.
    - `StreakDayBonus`: bonus progres hari streak berjalan.
    - `TierMultiplier`: multiplier berdasarkan Milestone tertinggi yang telah terbuka (misal Warrior `1.1x`, Prodigy `1.2x`, Virtuoso `1.5x`, dst.).
  - Jika Boss kalah sebelum Minggu 23:59 → semua anggota yang berkontribusi menerima hadiah Coin, EXP, dan Gem.
  - Hasil serangan langsung di-broadcast lewat WebSocket sehingga HP Boss berkurang secara realtime di layar anggota lain.

### 5.6 Community — Solusi Hemat Biaya Production (Menjawab Kekhawatiran Biaya)
> **Masalah:** Membuat clone Twitter/Threads penuh (upload gambar/video, timeline algoritmik realtime, infinite fan-out) akan menyebabkan biaya egress storage, database read, dan moderasi konten melonjak drastis — plus **berisiko tinggi menjadi celah konten NSFW/trigger PMO**.
### 6.6 Community — Solusi Hemat Biaya Production (Menjawab Kekhawatiran Biaya)
> **Masalah:** Clone Twitter/Threads penuh (upload gambar/video, algoritma ranking realtime) memicu biaya storage/egress tinggi dan berisiko menjadi celah konten NSFW/trigger PMO.

**Rekomendasi Arsitektur Community Hemat Biaya (Text-First Micro-Feed):**
1. **Text-Only Posts (Max 500 Karakter) di Fase Awal:** Menghilangkan upload gambar/video memangkas **>95% biaya storage & bandwidth egress**, sekaligus menjaga keamanan lingkungan recovery dari gambar pemicu PMO.
2. **Cursor-Based Pagination (10 Post/Load):** Menggunakan query SQL sederhana (`WHERE created_at < last_cursor LIMIT 10`) tanpa sistem fan-out kompleks.
3. **3 Tab Sederhana & Efisien:**
   - `Terbaru`: Sort by `created_at DESC` (indexed).
   - `Populer / Trending`: Query ringan berdasarkan `(like_count + comment_count * 2)` dalam 7 hari terakhir (di-cache 5 menit).
   - `Tersimpan`: Join dari `community_bookmarks` milik user.
4. **Auto-Moderation Murah & Aman:**
   - Filter kata kasar/NSFW/link eksternal di Edge Function sebelum insert.
   - Rate limit: maksimal 3 post/hari dan 20 komentar/hari per user.
   - Tombol **Laporkan (Report)**: jika sebuah post mendapat `>= 3` laporan unik, otomatis `is_hidden = true` hingga ditinjau.
5. **Opsi Bertahap (Cost-Zero di MVP):** Jika ingin biaya \$0 mutlak saat peluncuran MVP, tab Community bisa dibuka pada **Fase 2** (sementara di Fase 1 bisa berupa *Motivational Feed* statis dari tim/admin + link grup dukungan eksternal).
**Solusi Hemat Biaya (Text-First Micro-Feed di Custom Backend):**
1. **Text-Only Posts (Max 500 Karakter):** Memangkas >95% biaya storage & egress sekaligus menjaga lingkungan recovery aman dari gambar pemicu.
2. **Cursor-Based Pagination (10 Post/Load) + Redis Cache:** Tab `Populer (7 hari)` di-cache di Redis selama 5 menit sehingga query ke PostgreSQL hampir nol untuk traffic baca tinggi.
3. **Auto-Moderation:** Filter kata terlarang/link di Hono middleware, rate limit 3 post/hari via Redis, dan tombol **Report** (otomatis `is_hidden = true` jika `>= 3` laporan unik).
4. **Phase-Gate:** Dapat diluncurkan di Fase 2 setelah retensi Solo Recovery (Fase 1) stabil.

### 5.7 Profile, Notifikasi & Shop
- **Profile Screen:**
  - Menampilkan Avatar + Kostum/Pet aktif, Display Name, Level, Badge Tier tertinggi.
  - Ringkasan Statistik: Longest Streak, Total Relapse, Total Habits Positif, Total Rutinitas Selesai, Total Boss Damage.
  - Grid Milestone Badges (terbuka vs terkunci) & Misi Objektif.
  - Pengaturan: Edit Profil, Pengaturan Notifikasi, Restore Purchase, Hapus Akun (wajib untuk kepatuhan Google Play & App Store!).
- **Sistem Notifikasi (Hybrid Cost-Efficient):**
  - **Local Notifications (Gratis \$0 — 80% trafik):**
    - Pengingat Rutinitas harian (jam sesuai jadwal user).
    - Check-in malam / jam rawan relapse (misal 21:30 WIB).
    - Notifikasi lokal saat Streak mencapai hari Milestone (3, 7, 30, dst.).
  - **Remote Push Notifications via FCM (Gratis — 20% trafik):**
    - Weekly Boss muncul / hampir kalah / berhasil dikalahkan.
    - Mention di Clan Chat atau balasan di Community.
- **Shop & Inventory (Fase 3 / Post-MVP):**
  - Kategori item: `Karakter` (avatar baru), `Kostum`, `Kosmetik` (frame/background), dan `Pet`.
  - Pembelian menggunakan `Coin` (hasil gameplay) atau `Gem` (milestone / IAP) melalui transaksi atomik server (`RPC purchase_item`).
  - **Pet Buff System (Extensible):** Setiap Pet memiliki kolom `buff_config` JSONB (contoh: `{"type": "daily_hp_heal", "amount": 5}` atau `{"type": "exp_boost_pct", "amount": 10}`) yang dievaluasi saat login harian / penyelesaian habit (detail balancing ditentukan di Fase 3).
### 6.7 Profile, Notifikasi & Shop
- **Profile:** Avatar + Kostum/Pet, Display Name, Level, Statistik total, Grid Milestone Badges, Misi Objektif, Edit Profil, Pengaturan Notifikasi, Restore Purchase, dan **Hapus Akun** (wajib Store Compliance).
- **Notifikasi Hybrid:**
  - **Local Notifications (Gratis \$0 — 80% trafik):** Pengingat rutinitas harian, check-in jam rawan relapse, notifikasi hari milestone.
  - **Push Notifications via FCM (Gratis — 20% trafik):** Dikirim dari Hono via `firebase-admin` untuk event Clan Boss & balasan Community.
- **Shop & Inventory (Fase 3):** Katalog `Karakter`, `Kostum`, `Kosmetik`, dan `Pet` (dibeli dengan Coin/Gem melalui transaksi atomik server). Pet mendukung `buff_config` JSONB extensible (contoh: `{"type": "daily_hp_heal", "amount": 5}`).

---

## 6. Keputusan Arsitektur (Architectural Decision Records / ADR)
## 7. Keputusan Arsitektur (Architectural Decision Records / ADR)

| ADR | Keputusan | Alasan Pemilihan | Alternatif yang Ditolak |
|---|---|---|---|
| **ADR-01: Backend** | **Supabase** (PostgreSQL + Auth + Realtime + Edge Functions + `pg_cron`) | Data Freeme sangat relasional (Users ↔ Habits ↔ Logs ↔ Clans ↔ Boss ↔ Shop). SQL RPC menjamin transaksi ekonomi atomik & anti-cheat. Biaya flat/terprediksi (\$0 Free → \$25 Pro). | **Firebase Firestore:** Biaya per-read/write mudah meledak pada Community feed & Clan chat; query agregasi untuk Weekly Boss & Leaderboard lebih rumit. |
| **ADR-02: State Management** | **Tetap `Provider`** + Repository & Service Layer | `pubspec.yaml` sudah memakai `provider: ^6.1.1`. Cukup bersih, ringan, dan meminimalkan refactor ulang. | **GetX** (sudah ditinggalkan di codebase) atau **BLoC** (terlalu boilerplate untuk tim kecil/solo). |
| **ADR-03: Routing** | **Upgrade ke `go_router`** | Mendukung declarative Auth Guard (`isLoggedIn` & `isOnboarded`) dan Deep Linking dari Push Notification langsung ke halaman Clan/Challenge. | `onGenerateRoute` manual (sulit menangani deep link & nested redirect). |
| **ADR-04: Local DB** | **`Drift` (SQLite) + `flutter_secure_storage`** | Mendukung offline-first penuh, query relasional lokal, dan stream reaktif langsung ke UI. | `SharedPreferences` saja (tidak cocok untuk riwayat streak & ratusan log habit). |
| **ADR-05: IAP & Subscription** | **RevenueCat** | Mengelola validasi struk Google Play Billing & Apple StoreKit otomatis + webhook langsung ke Supabase Edge Function. | Implementasi verifikasi receipt Play/App Store manual (rawan bug & memakan waktu). |
| **ADR-06: Asset Delivery** | **Bundled SVG/PNG untuk Core + Cloudflare R2 untuk Shop** | Aset inti (`char_1`, `char_2`, `badge_0..6`) instan tanpa internet. Aset ekspansi Shop di-host di R2 (**\$0 egress fee**) agar ukuran APK tetap kecil (<30 MB). | Menyimpan ratusan aset shop di dalam APK (membengkakkan ukuran download). |
| **ADR-01: Custom Backend** | **Bun + Hono + Drizzle ORM + PostgreSQL 16 + Redis 7** | Development super cepat (TypeScript end-to-end + Zod), performa runtime mendekati Go, native WebSocket built-in untuk Clan Chat, dan biaya VPS flat jauh lebih murah daripada BaaS saat scale. | **Supabase/Firebase:** Biaya per-seat/read-write lebih mahal saat MAU besar dan kontrol game logic/custom WS lebih terbatas. |
| **ADR-02: State Management** | **Tetap `Provider`** + Repository & DataSource Layer | `pubspec.yaml` sudah memakai `provider: ^6.1.1`. Memisahkan `RemoteDataSource` (Dio) dan `LocalDataSource` (Drift) menjaga kode tetap bersih. | **GetX** (sudah ditinggalkan) atau **BLoC** (boilerplate tinggi untuk tim kecil). |
| **ADR-03: Routing** | **Upgrade ke `go_router`** | Mendukung declarative Auth Guard (`isLoggedIn` & `isOnboarded`) dan Deep Linking dari Push Notification. | `onGenerateRoute` manual. |
| **ADR-04: Local DB** | **`Drift` (SQLite) + `flutter_secure_storage`** | Offline-first penuh untuk solo recovery & penyimpanan JWT terenkripsi. | `SharedPreferences` saja. |
| **ADR-05: IAP & Subscription** | **RevenueCat** | Validasi receipt Google Play & Apple StoreKit otomatis + webhook langsung ke endpoint Hono (`/v1/webhooks/revenuecat`). | Verifikasi receipt manual di backend. |
| **ADR-06: Asset & Backup** | **Cloudflare R2** | **\$0 egress fee** untuk aset Shop dinamis sekaligus tempat menyimpan backup harian `pg_dump` PostgreSQL. | AWS S3 (ada biaya egress bandwidth). |

---

## 7. Dependency & Requirement (Flutter Packages & Third-Party)
## 8. Dependency & Requirement

### 7.1 Flutter Packages (`pubspec.yaml`)

### 8.1 Flutter Packages (`pubspec.yaml`)
| Kategori | Package | Fungsi |
|---|---|---|
| **State & Routing** | `provider` *(sudah ada)*, `go_router` | State management & declarative routing + auth guard. |
| **Backend & Network** | `supabase_flutter`, `connectivity_plus` | Auth, PostgreSQL RPC, Realtime, dan deteksi status offline/online. |
| **State & Routing** | `provider` *(ada)*, `go_router` | State management & declarative routing + auth guard. |
| **Networking & Realtime** | `dio`, `web_socket_channel`, `connectivity_plus` | REST API client (JWT auto-refresh interceptor), WebSocket Clan Chat, & status koneksi. |
| **Auth OAuth** | `google_sign_in`, `sign_in_with_apple` | Login Google (Android/iOS) & Apple Sign-In (wajib iOS). |
| **Local Storage** | `drift`, `sqlite3_flutter_libs`, `path_provider`, `flutter_secure_storage`, `shared_preferences` | Database lokal offline-first, enkripsi token, dan preferensi ringan. |
| **Notifikasi** | `flutter_local_notifications`, `timezone`, `firebase_core`, `firebase_messaging` | Pengingat lokal terjadwal + Push Notification dari server. |
| **UI & Visual** | `flutter_svg` *(sudah ada)*, `percent_indicator` *(sudah ada)*, `intl`, `cached_network_image`, `shimmer` | Format tanggal lokal (`id_ID`), loading skeleton, cache gambar shop. |
| **Monetisasi (Fase 3)** | `purchases_flutter` (RevenueCat) | In-App Purchase (Gem) & Subscription (Freeme+). |
| **Observability** | `sentry_flutter` | Crash reporting & error tracking di production. |
| **Local Storage** | `drift`, `sqlite3_flutter_libs`, `path_provider`, `flutter_secure_storage`, `shared_preferences` | Database lokal offline-first, enkripsi JWT, & preferensi UI. |
| **Notifikasi** | `flutter_local_notifications`, `timezone`, `firebase_core`, `firebase_messaging` | Pengingat lokal terjadwal + Push Notification (FCM). |
| **UI & Visual** | `flutter_svg` *(ada)*, `percent_indicator` *(ada)*, `intl`, `cached_network_image`, `shimmer` | Format tanggal lokal (`id_ID`), skeleton loading, & cache aset shop. |
| **Monetisasi & Monitoring** | `purchases_flutter` (RevenueCat), `sentry_flutter` | IAP/Subscription & crash reporting. |

### 7.2 Akun & Layanan Third-Party yang Dibutuhkan
1. **Supabase Account:** Database PostgreSQL, Auth, Realtime, Edge Functions, `pg_cron`.
2. **Google Cloud Console:** OAuth 2.0 Client ID (Android SHA-1/SHA-256 & iOS) untuk Google Sign-In.
3. **Firebase Project:** Khusus untuk **Firebase Cloud Messaging (FCM)** (Gratis) & opsional Crashlytics/Analytics.
4. **Google Play Console:** Registrasi developer untuk distribusi Android & Google Play Billing.
5. **Apple Developer Program:** Wajib jika rilis ke iOS App Store & Sign in with Apple.
6. **RevenueCat Account:** Sinkronisasi status langganan/IAP ke Supabase (Gratis hingga \$2.500 MTR/bulan).
7. **Sentry Account:** Monitoring crash & performa production (Gratis hingga 5.000 error/bulan).
8. **Cloudflare R2 (Fase 3):** Object storage untuk aset Shop dinamis (Gratis 10 GB storage, \$0 egress).
### 8.2 Backend Packages (`freeme-api/package.json`)
| Kategori | Package | Fungsi |
|---|---|---|
| **Runtime & Web Framework** | `bun` (runtime), `hono`, `@hono/zod-validator`, `zod` | HTTP API super cepat, middleware, & validasi skema request. |
| **Database & Cache** | `drizzle-orm`, `drizzle-kit`, `postgres`, `ioredis` | Type-safe PostgreSQL ORM, migrasi SQL, & Redis client. |
| **Auth & Security** | `jose`, `google-auth-library` | JWT signing/verification (HS256/EdDSA) & verifikasi Google ID Token. |
| **Jobs, Push & Email** | `croner`, `firebase-admin`, `resend` | Cron Weekly Boss & cleanup, kirim FCM Push, & email reset password. |
| **Observability** | `@sentry/bun` | Error tracking & latency monitoring backend. |

### 7.3 Kepatuhan Store (App Store & Play Store Compliance)
- **Account Deletion In-App:** Wajib menyediakan tombol *"Hapus Akun & Semua Data"* di halaman Profile (syarat mutlak Google Play & Apple Review).
- **Privacy Policy & Terms of Service:** Hosting halaman statis gratis (Cloudflare Pages / GitHub Pages) berisi kebijakan privasi data sensitif (kesehatan/kebiasaan).
- **Content Moderation (UGC Compliance):** Karena ada Clan Chat & Community, wajib ada fitur **Report User/Post**, **Block User**, dan **EULA** agar aplikasi tidak ditolak saat review App Store/Play Store.
### 8.3 Akun & Layanan Third-Party yang Dibutuhkan
1. **Cloud VPS Provider:** Hetzner Cloud / DigitalOcean / Vultr / Biznet Gio (untuk Docker: Bun + PostgreSQL + Redis + Caddy).
2. **Domain & DNS:** Cloudflare DNS (Gratis) + domain `.com` / `.app` (untuk `api.freeme.app` & halaman Privacy Policy).
3. **Google Cloud Console:** OAuth 2.0 Client ID untuk Google Sign-In.
4. **Firebase Project:** Khusus **Firebase Cloud Messaging (FCM)** (Gratis).
5. **Resend Account:** Email transaksional verifikasi & reset password (Gratis hingga 3.000 email/bulan).
6. **Cloudflare R2:** Hosting aset Shop & backup otomatis PostgreSQL (Gratis 10 GB, \$0 egress).
7. **Google Play Console & Apple Developer Program:** Distribusi aplikasi & billing.
8. **RevenueCat & Sentry:** Manajemen IAP/Subscription & crash monitoring (Free Tier di awal).

### 8.4 Kepatuhan Store (App Store & Play Store Compliance)
- **Account Deletion In-App:** Wajib menyediakan tombol *"Hapus Akun & Semua Data"* (`DELETE /v1/account`).
- **Privacy Policy & Terms of Service:** Hosting statis gratis di Cloudflare Pages.
- **UGC Moderation:** Fitur **Report**, **Block User**, dan **EULA** wajib aktif sebelum merilis Clan Chat & Community.

---

## 8. Estimasi Biaya Production (Cost Breakdown)
## 9. Estimasi Biaya Production (Self-Hosted Custom Backend)

> **Asumsi Kurs:** `1 USD ≈ Rp 16.000`  
> **Catatan:** Estimasi ini menggunakan arsitektur hemat biaya (Supabase + Local Notifications + Text-First Community + Cloudflare R2).
> **Asumsi Kurs:** `1 USD ≈ Rp 16.000`

### 8.1 Biaya Tetap & Registrasi Store (Fixed / Administrative)
### 9.1 Biaya Tetap & Registrasi Store (Fixed / Administrative)
| Item | Biaya (USD) | Estimasi (IDR) | Siklus |
|---|---|---|---|
| **Google Play Developer Account** | \$25 | ~Rp 400.000 | Sekali bayar (One-time) |
| **Apple Developer Program** *(jika rilis iOS)* | \$99 | ~Rp 1.584.000 | Per tahun |
| **Domain (.com / .id) untuk Privacy Policy & Deep Link** | \$12 | ~Rp 192.000 | Per tahun |
| **Domain (.com / .app)** | \$12 | ~Rp 192.000 | Per tahun |

### 8.2 Biaya Operasional Bulanan Berdasarkan Skala Pengguna (MAU)
### 9.2 Biaya Operasional Bulanan Berdasarkan Skala Pengguna (MAU)

| Layanan | Tahap 0: MVP<br>(0 – 1.000 MAU) | Tahap 1: Early Growth<br>(1.000 – 10.000 MAU) | Tahap 2: Scale Up<br>(10.000 – 50.000 MAU) | Tahap 3: High Scale<br>(50.000 – 100.000+ MAU) |
|---|---|---|---|---|
| **Supabase (DB, Auth, Realtime, Edge)** | **\$0** (Free Tier: 500MB DB, 50K MAU Auth) | **\$25** (Pro Plan: 8GB DB, 100K MAU, no pause) | **\$50 – \$90** (Pro + Small/Medium Compute) | **\$150 – \$300** (Large Compute + Read Replica) |
| **Firebase FCM (Push Notif)** | **\$0** (Unlimited) | **\$0** (Unlimited) | **\$0** (Unlimited) | **\$0** (Unlimited) |
| **Local Notifications** | **\$0** (On-device) | **\$0** (On-device) | **\$0** (On-device) | **\$0** (On-device) |
| **Cloudflare R2 (Aset Shop)** | **\$0** (<10GB, \$0 egress) | **\$0** (<10GB, \$0 egress) | **\$1 – \$5** | **\$5 – \$15** |
| **VPS Server (App + DB + Redis)** | **\$5 – \$7** (1 VPS 2 vCPU / 4GB RAM) | **\$10 – \$15** (1 VPS 4 vCPU / 8GB RAM) | **\$35 – \$55** (Pisah VPS App + Managed Postgres / VPS DB dedicated) | **\$90 – \$160** (2x VPS App Load Balanced + Dedicated DB + Redis) |
| **Firebase FCM & Local Notif** | **\$0** | **\$0** | **\$0** | **\$0** |
| **Resend (Email Auth)** | **\$0** (<3K email/bln) | **\$0** (<3K email/bln) | **\$20** (Pro 50K email) | **\$20** |
| **Cloudflare R2 (Shop + DB Backup)** | **\$0** (<10GB, \$0 egress) | **\$0** (<10GB, \$0 egress) | **\$1 – \$3** | **\$5 – \$15** |
| **Sentry (Error Monitoring)** | **\$0** (Developer Free) | **\$0** (Developer Free) | **\$26** (Team Plan) | **\$26 – \$80** |
| **RevenueCat (IAP/Sub)** | **\$0** (<\$2.5K MTR) | **\$0** (<\$2.5K MTR) | **1% MTR** *(hanya jika revenue >\$2.5K)* | **1% MTR** |
| **Total Estimasi / Bulan (USD)** | **\$0 / bln** | **~\$25 / bln** | **~\$77 – \$121 / bln** | **~\$181 – \$395 / bln** |
| **Total Estimasi / Bulan (IDR)** | **Rp 0 / bln** | **~Rp 400.000 / bln** | **~Rp 1,2 – 1,9 Juta / bln** | **~Rp 2,9 – 6,3 Juta / bln** |
| **RevenueCat (IAP/Sub)** | **\$0** (<\$2.5K MTR) | **\$0** (<\$2.5K MTR) | **1% MTR** *(jika >\$2.5K)* | **1% MTR** |
| **Total Estimasi / Bulan (USD)** | **~\$5 – \$7 / bln** | **~\$10 – \$15 / bln** | **~\$82 – \$104 / bln** | **~\$141 – \$275 / bln** |
| **Total Estimasi / Bulan (IDR)** | **~Rp 80rb – 115rb / bln** | **~Rp 160rb – 240rb / bln** | **~Rp 1,3 – 1,7 Juta / bln** | **~Rp 2,2 – 4,4 Juta / bln** |

> **⚠️ Catatan Penting Supabase Free Tier:** Project pada Free Tier akan otomatis *pause* jika tidak ada aktivitas selama 7 hari. Segera upgrade ke **Supabase Pro (\$25/bln)** saat masuk tahap *public launch* agar database selalu aktif, memiliki backup harian otomatis, dan limit Realtime/Edge Function yang aman.
### 9.3 Strategi Penghematan Biaya (Cost Optimization Playbook)
1. **1 VPS untuk Semua di Tahap 0–1:** Dengan **Bun + Hono** yang super irit RAM, satu VPS 4GB RAM (~Rp 80rb–115rb/bln) sudah lebih dari cukup menjalankan Docker Compose berisi Bun API, PostgreSQL 16, Redis 7, dan Caddy.
2. **Local Notifications untuk 80% Reminder:** Jadwalkan pengingat rutinitas & malam di perangkat user (`flutter_local_notifications`), sehingga beban CPU & FCM server minimal.
3. **Text-First Community & Auto-Prune Chat:** Tanpa upload gambar/video di feed + hapus chat clan >30 hari otomatis via Croner agar ukuran disk VPS & backup tetap kecil.
4. **Redis Caching untuk Read Berat:** Cache tab `Community Populer`, `game_config`, dan `shop_items` di Redis sehingga 90% request tidak menyentuh PostgreSQL.
5. **WebSocket On-Demand:** Koneksi `WSS /ws/clans/:id` hanya dibuka saat user berada di halaman `ClansChatPage` / `ClansMissionPage` dan ditutup saat keluar halaman.

### 8.3 Strategi Penghematan Biaya (Cost Optimization Playbook)
1. **Gunakan Local Notifications untuk 80% Reminder:** Jadwalkan pengingat rutinitas & malam di perangkat user (`flutter_local_notifications`), sehingga tidak perlu cron job server yang mengirim jutaan push per hari.
2. **Text-First Community & Auto-Prune Clan Chat:** Hindari upload gambar/video di feed pada fase awal dan hapus pesan chat >30 hari secara otomatis agar ukuran PostgreSQL tetap ramping (<8 GB).
3. **Timer di Client, Validasi di Event:** Jangan mengirim heartbeat setiap menit ke server. Cukup simpan `started_at` sekali saat `Set Goals`, lalu hitung counter detik di Flutter.
4. **Optimasi Realtime Subscription:** Subscribe ke channel `clan_messages` **hanya** saat user membuka layar `ClansChatPage` dan `unsubscribe()` saat keluar halaman (menghemat concurrent connections Supabase secara drastis).

---

## 9. Roadmap Implementasi Bertahap (Execution Plan)
## 10. Roadmap Implementasi Bertahap (Execution Plan)

### Fase 1 — MVP Core Solo Recovery (Siap Soft Launch)
- [ ] Setup Supabase Project, skema tabel inti (`profiles`, `user_diagnose`, `user_stats`, `streak_sessions`, `milestones`, `habits`, `habit_logs`, `routines`, `routine_logs`, `game_config`), dan RLS policies.
- [ ] Integrasi Auth (Email/Password + Google Sign-In) + `go_router` guards + perbaikan form `SignInPage`.
- [ ] Implementasi 4 langkah Diagnose (`Display Name` + clickable chips, `Gender` warna Biru/Pink, `Avatar` `char_1`/`char_2`, `Alasan Kuat` multi-select + severity scoring).
- [ ] Implementasi Home Core: `CharacterStats` (label rata kanan responsif), Circular 24h progress kuning, Realtime counter, State Machine `Set Goals` ↔ `Relapse`, Milestone Streak (`3, 7, 30, 90, 120, 365`), dan Riwayat Perjalanan.
- [ ] Implementasi Challenge: CRUD Habits (`+` reward / `-` HP penalty) & CRUD Rutinitas (checklist reward tanpa HP penalty) dengan Local DB (`Drift`) + sync.
- [ ] Implementasi Local Notifications, Profile Stats, dan tombol Delete Account.
- [ ] **Backend (`freeme-api`):** Setup proyek `Bun + Hono + Drizzle + PostgreSQL + Redis + Docker Compose`; implementasi Auth (Email/Pass + Google OAuth + JWT Refresh), Diagnose, Home/Streaks/Milestones, Habits (`+`/`-`), Routines, dan Delete Account.
- [ ] **Flutter Core:** Setup `Dio` (JWT interceptor), `go_router` (Auth & Onboarding guards), `Drift` (offline-first DB), dan perbaikan bug minor (`SignInPage`, `DiagnoseDetailPage`, `MilestoneStreak` 365 hari, `CharacterStats` label rata kanan).
- [ ] **Flutter Fitur Inti:** Implementasi 4 langkah Diagnose, Home (Circular 24h kuning, Realtime counter, `Set Goals` ↔ `Relapse`, Milestone, Riwayat), Challenge (Habits & Rutinitas), Local Notifications, dan Profile Stats.
- [ ] **Deploy MVP:** Deploy `freeme-api` ke VPS dengan Caddy (Auto HTTPS) + setup backup harian PostgreSQL ke Cloudflare R2.

### Fase 2 — Social, Clans & Retention
- [ ] Implementasi Clans: Browse, Join, Create, Member List, dan Realtime Clan Chat (dengan auto-unsubscribe & retention policy).
- [ ] Implementasi Weekly Boss Rush (1x serang/hari, server-side damage calculation berdasarkan Habits + Routines + Streak + Milestone Tier, `pg_cron` weekly reset).
- [ ] Implementasi Community (Text-First Micro-Feed: Terbaru, Populer, Tersimpan + Like/Comment/Bookmark + Report/Block moderation).
- [ ] Integrasi FCM Push Notifications & In-App Notification Inbox.
- [ ] **Backend & Flutter Clans:** CRUD Clan, Join/Leave, Bun Native WebSocket Clan Chat (+ Redis Pub/Sub & Cron pruning 30 hari), dan Weekly Boss Rush (1x serang/hari, server-side damage calculation, Cron reset tiap Senin).
- [ ] **Backend & Flutter Community:** Text-First Micro-Feed (`Terbaru`, `Populer` cached Redis, `Tersimpan`), Like/Comment/Bookmark, dan Auto-Moderation (keyword filter, rate limit, Report/Block).
- [ ] **Push Notifications:** Integrasi `firebase-admin` (backend) + `firebase_messaging` (Flutter) & In-App Notification Inbox.

### Fase 3 — Economy, Shop & Monetization
- [ ] Implementasi Shop & Inventory: Karakter tambahan, Kostum, Kosmetik, dan Pet (dengan extensible `buff_config`).
- [ ] Integrasi RevenueCat untuk Freeme+ Subscription & Gem Packs IAP.
- [ ] Tuning & balancing final formula EXP/Coin/HP/Boss Damage di `game_config` berdasarkan data retensi aktual (PostHog/Sentry).
- [ ] **Shop & Inventory:** Katalog Karakter tambahan, Kostum, Kosmetik, dan Pet (`buff_config`), hosting aset di Cloudflare R2, transaksi pembelian atomik.
- [ ] **Monetisasi:** Integrasi RevenueCat (`purchases_flutter` + webhook `POST /v1/webhooks/revenuecat`) untuk **Freeme+ Subscription** dan **Gem Packs**.
- [ ] **Balancing & Tuning:** Analisis data retensi & penyesuaian nilai EXP/Coin/HP/Boss Damage melalui tabel `game_config`.
