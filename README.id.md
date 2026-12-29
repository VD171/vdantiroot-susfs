<!--
  ======================================================================
   VDANTIROOT-SUSFS  ::  SUSFS definitions
   The SUSFS definitions (and only those) extracted from a larger private module, shared standalone as a reference.

   Copyright (C) 2026  VD171
   SPDX-License-Identifier: MIT

   Free software under the MIT License; see the LICENSE file.

   Site           : https://vd171.ru
   Site           : https://vd.priv8.ru
   Site           : https://vd171.github.io/VD-Modules/
   Source         : https://github.com/VD171/vdantiroot-susfs
   GitHub         : @VD171 https://github.com/VD171
   XDA-Developers : @VD171 https://xdaforums.com/m/vd171.4699873/
   Telegram       : @VD_Priv8 https://t.me/VD_Priv8
   Channel        : @Priv8_VD https://t.me/Priv8_VD
   Discord        : @VD.Priv8 https://discord.com/users/1296831918989639721
   E-mail         : vd.priv8@pm.me
  ======================================================================
-->

# vdantiroot-susfs

Definisi **SUSFS** (dan hanya itu), diekstrak dari modul privat yang lebih besar dan dibagikan
secara mandiri sebagai referensi. Mencakup `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` dan jalur sdcard.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · Bahasa Indonesia · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## Cara kerja

`susfs.sh` secara otomatis mendeteksi varian SUSFS mana yang ada dan merutekan perintahnya:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` dan `add_sus_kstat` melalui node `/proc/susfs_*`. Perintah lainnya tetap memanggil biner `ksu_susfs`.
- **Classic** (susfs4ksu via `ksu_susfs`): menerapkan semuanya melalui biner `ksu_susfs`.
- **None**: menjadi no-op.

## Dependensi lingkungan

Ini bukan skrip mandiri, melainkan cuplikan yang berjalan **di dalam** modul, jadi ia mengharapkan:

- `$BIN`, direktori tempat biner `ksu_susfs` berada.

Blok `add_sus_map` secara otomatis menemukan pustaka Zygisk dari setiap modul yang terpasang, jadi tidak
ada daftar per modul yang perlu dikelola. Sesuaikan entri `add_sus_path` dengan jalur yang ingin Anda sembunyikan.

## Alternatif

Jika Anda tidak memiliki milik sendiri, **BRENE** adalah alternatif:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## Agen AI

Kontributor AI dan agen disambut baik, dengan standar peninjauan yang sama seperti manusia. Ini adalah
satu skrip POSIX `sh` mandiri, jadi jaga agar tetap bersih secara dialek (`sh -n` harus lolos) dan baca
[Wiki](../../wiki) sebelum mengubah logika penyembunyian.

## Dokumentasi

Dokumentasi lengkap ada di [Wiki](../../wiki), satu halaman per bahasa.

Setiap halaman wiki juga diterjemahkan ke semua bahasa yang didukung, pilih milik Anda dari pengalih di bagian atas setiap halaman.

## Lihat juga

Lihat [katalog VD-Modules](https://github.com/VD171/VD-Modules) lengkap untuk setiap modul publik VD171.

## Kontak

- Site           : https://vd171.ru
- Site           : https://vd.priv8.ru
- Site           : https://vd171.github.io/VD-Modules/
- Source         : https://github.com/VD171/vdantiroot-susfs
- GitHub         : [@VD171](https://github.com/VD171)
- XDA-Developers : [@VD171](https://xdaforums.com/m/vd171.4699873/)
- Telegram       : [@VD_Priv8](https://t.me/VD_Priv8)
- Channel        : [@Priv8_VD](https://t.me/Priv8_VD)
- Discord        : [@VD.Priv8](https://discord.com/users/1296831918989639721)
- E-mail         : vd.priv8@pm.me

## Lisensi

vdantiroot-susfs dilisensikan di bawah Lisensi MIT. Lihat [LICENSE](LICENSE).

## Merek dagang

Android, KernelSU, APatch, Magisk dan SUSFS adalah milik pemiliknya masing-masing. Proyek ini tidak berafiliasi dengan atau didukung oleh mereka.

## Tag

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **Gabung ke channel untuk pembaruan:** @Priv8_VD https://t.me/Priv8_VD
