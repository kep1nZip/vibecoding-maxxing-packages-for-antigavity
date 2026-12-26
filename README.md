# vibecoding-maxxing-packages-for-antigravity

Kumpulan terkurasi **agent skills (`.md`)** yang ringan, rapi, dan siap dipakai di Antigravity maupun AI coding assistant lainnya—lintas project dan lintas device lewat Git.

> **Kenapa dibuat seperti ini?**  
> File `SKILL.md` inti disimpan langsung di folder `skills/` (ringan & siap pakai), sedangkan 25 repo sumber aslinya diunduh ke folder sementara `_vendor/` yang **otomatis diabaikan oleh Git** (`.gitignore`). Jadi repo ini tetap ringan, tidak ada duplikat, dan gampang di-update kapan saja.

---

## 📁 Struktur Folder

```text
vibecoding-maxxing-packages-for-antigravity/
├── README.md                  # Panduan ini
├── AGENTS.md                  # Aturan default/global saat ngoding bareng AI
├── .gitignore                 # Mengabaikan folder _vendor/ agar repo tetap ringan
├── skills/                    # 47 SKILL.md inti (ringan, sudah dikurasi & tanpa duplikat)
│   ├── vibe-coding/           # Testing, PRD, debugging, MCP, skill creator
│   ├── security/              # Semgrep, fuzzing, diff review, supply chain audit
│   ├── ui-design/             # Frontend design, UI/UX, slides, animation, assets
│   ├── marketing/             # Copywriting, SEO, AI SEO, pricing, A/B testing
│   ├── video-editing/         # FFmpeg, Remotion, captions, maps, GIF
│   └── softdev-starred/       # Taste skill, archify, diagram, hallmark, clone web
├── sources/
│   └── links-catalog.md       # Daftar repo besar/framework & catatan repo arsip
└── scripts/
    ├── sync-skills.ps1        # Unduh / update semua repo sumber ke _vendor/
    └── curate-skills.ps1      # Salin SKILL.md inti dari _vendor/ ke skills/
```

---

## 🚀 Cara Pakai Cepat (Langsung Pakai)

Karena folder `skills/` sudah berisi 47 `SKILL.md` inti, kamu tidak wajib menjalankan skrip apa pun untuk mulai pakai.

1. **Clone repo ini ke komputer kamu:**
   ```bash
   git clone https://github.com
   ```
2. **Panggil di chat Antigravity menggunakan `@mention` sesuai kebutuhan saja (hemat konteks):**
   * Contoh aturan umum: `@AGENTS.md`
   * Contoh bikin UI: `@skills/ui-design/frontend-design/SKILL.md`
   * Contoh bikin PRD: `@skills/vibe-coding/vibe-prd/SKILL.md`
3. **Update di device lain:**  
   Cukup jalankan `git pull` di dalam folder repo.

---

## 🛠️ Tutorial Lengkap: Install / Update Ulang Semua Skills dari Sumber Asli

Ikuti langkah ini kalau kamu ingin mengunduh semua repo upstream terbaru ke `_vendor/` dan memperbarui isi folder `skills/`.

> **Catatan Windows:** Semua perintah di bawah ini dijalankan dari **Command Prompt (CMD)** di dalam folder repo.

### Langkah 1: Masuk ke folder project
```cmd
cd /d "D:\!PROJECT\vibecoding-maxxing-packages-for-antigravity"
```
*(Sesuaikan path jika kamu meletakkan folder di lokasi lain.)*

### Langkah 2: (Opsional) Perbesar buffer Git
Lakukan ini kalau internet sering putus atau muncul error `RPC failed; curl 56 Recv failure: Connection was reset` saat clone repo besar:
```cmd
git config --global http.postBuffer 524288000
```

### Langkah 3: Unduh / update semua repo upstream ke `_vendor/`
```cmd
powershell -ExecutionPolicy Bypass -File .\scripts\sync-skills.ps1
```
* **Pertama kali:** Skrip akan menampilkan `[CLONE]` hijau dan mengunduh 25 repo ke `_vendor/`.
* **Kalau dijalankan ulang nanti:** Skrip otomatis menampilkan `[UPDATE]` dan hanya menarik pembaruan terbaru.
* **Kalau ada repo yang gagal karena koneksi ke-reset:** Jalankan saja perintah yang sama sekali lagi; repo yang sudah berhasil tidak akan di-clone ulang.

### Langkah 4: (Opsional) Cek daftar semua `SKILL.md` yang ada di `_vendor/`
Kalau kamu penasaran atau ingin melihat skill lain yang belum masuk ke `skills/`:
```cmd
dir /s /b _vendor\*SKILL*.md
```

### Langkah 5: Salin semua 47 `SKILL.md` inti ke folder `skills/`
```cmd
powershell -ExecutionPolicy Bypass -File .\scripts\curate-skills.ps1
```
Setelah selesai, akan muncul daftar `[OK]` hijau untuk ke-6 kategori (`vibe-coding`, `security`, `ui-design`, `marketing`, `video-editing`, `softdev-starred`).

---

## 🎯 Mau Pakai Sebagian Kategori Saja?

Kalau kamu hanya butuh 1–2 kategori (misalnya `vibe-coding` dan `softdev-starred`) dan tidak mau memenuhi project dengan kategori lain, ada 2 cara gampang:

### Cara A: Salin manual folder yang dibutuhkan saja (Paling Gampang)
Setelah clone repo ini, cukup copy hanya folder kategori yang kamu mau dari `skills/` ke folder project kamu:
* `skills/vibe-coding/`
* `skills/softdev-starred/`

Atau pakai perintah CMD:
```cmd
xcopy /E /I "D:\!PROJECT\vibecoding-maxxing-packages-for-antigravity\skills\vibe-coding" "D:\!PROJECT\project-kamu\skills\vibe-coding"
xcopy /E /I "D:\!PROJECT\vibecoding-maxxing-packages-for-antigravity\skills\softdev-starred" "D:\!PROJECT\project-kamu\skills\softdev-starred"
```

### Cara B: Hapus kategori yang tidak dipakai di folder repo lokal
Kalau kamu memang cuma fokus di kategori tertentu:
1. Hapus folder kategori yang tidak dibutuhkan di dalam `skills/` (misalnya `marketing/`, `security/`, `video-editing/`, `ui-design/`).
2. Di `scripts/curate-skills.ps1`, beri tanda komentar `#` pada baris kategori yang tidak ingin disalin lagi saat update.

---

## 📝 Catatan Duplikasi & Status Repo

* `nextlevelbuilder/ui-ux-pro-max-skill` disimpan satu kali di `skills/ui-design/` (tidak diduplikat di `softdev-starred/`).
* `zarazhangrui/frontend-slides` disimpan satu kali di `skills/ui-design/` (tidak diduplikat di `softdev-starred/`).
* `gsd-build/get-shit-done` telah diarsipkan (*archived*) — gunakan penggantinya `open-gsd/gsd-core`.
* Repo framework/CLI besar (`shadcn-ui/ui`, `calesthio/OpenMontage`, `heygen-com/hyperframes`, dll.) tidak di-vendor ke sini dan hanya dicatat di `sources/links-catalog.md`.
