# AGENT-SKILLS-for-ANTIGRAVITY

Koleksi terkurasi agent skills (`.md`) untuk dipakai lintas project dan lintas device lewat Git.

## Struktur Folder
- `AGENTS.md` — Aturan default/global saat memakai skill di project mana pun.
- `skills/` — Kumpulan file `.md` ringan yang siap di-`@mention`.
  - `vibe-coding/`
  - `security/`
  - `ui-design/`
  - `marketing/`
  - `video-editing/`
  - `softdev-starred/`
- `sources/links-catalog.md` — Daftar referensi lengkap & repo besar/framework (tidak di-vendor ke sini).
- `scripts/sync-skills.ps1` — Helper PowerShell untuk clone/update repo upstream ke `_vendor/`.

## Catatan Duplikasi & Status Repo
- `nextlevelbuilder/ui-ux-pro-max-skill` disimpan **satu kali** di `skills/ui-design/` (tidak diduplikat di `softdev-starred/`).
- `zarazhangrui/frontend-slides` disimpan **satu kali** di `skills/ui-design/` (tidak diduplikat di `softdev-starred/`).
- `gsd-build/get-shit-done` **archived** — gunakan penggantinya `open-gsd/gsd-core`.
- Repo framework/CLI besar (`shadcn-ui/ui`, `calesthio/OpenMontage`, `heygen-com/hyperframes`, dll.) hanya dicatat di `sources/links-catalog.md`.

## Cara Pakai Cepat
1. Jalankan `.\scripts\sync-skills.ps1` di PowerShell untuk mengunduh/update repo upstream ke `_vendor/`.
2. Copy atau referensi file `.md` yang paling sering dipakai ke subfolder `skills/`.
3. Di device lain, cukup `git pull` repo ini.
