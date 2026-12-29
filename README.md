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

The **SUSFS** definitions (and only those), extracted from a larger private module and shared
standalone as a reference. Covers `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` and the sdcard paths.

> **Languages:** English · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## How it works

`susfs.sh` auto-detects which SUSFS variant is present and routes the commands:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` and `add_sus_kstat` go through the `/proc/susfs_*` nodes; the other commands still call the `ksu_susfs` binary.
- **Classic** (susfs4ksu via `ksu_susfs`): applies everything through the `ksu_susfs` binary.
- **None**: becomes a no-op.

## Environment dependencies

This is not a standalone script, it is an excerpt that runs **inside** the module, so it expects:

- `$BIN`, the directory where the `ksu_susfs` binary lives.

The `add_sus_map` block auto-discovers every installed module's Zygisk library, so there is no
per-module list to keep. Adjust the `add_sus_path` entries to the paths you want hidden.

## Alternative

If you do not own yours, **BRENE** is an alternative:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## AI agents

AI and agent contributors are welcome, held to the same review bar as humans. This is one
self-contained POSIX `sh` script, so keep it dialect-clean (`sh -n` must pass) and read the
[Wiki](../../wiki) before changing the hiding logic.

## Documentation

Full documentation lives in the [Wiki](../../wiki), one page per language.

Every wiki page is also translated to all supported languages, pick yours from the switcher at the top of each page.

## See also

See the full [VD-Modules catalog](https://github.com/VD171/VD-Modules) for every public VD171 module.

## Contacts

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

## License

vdantiroot-susfs is licensed under the MIT License. See [LICENSE](LICENSE).

## Trademarks

Android, KernelSU, APatch, Magisk and SUSFS belong to their respective owners. This project is not affiliated with or endorsed by them.

## Tags

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **Join the channel for updates:** @Priv8_VD https://t.me/Priv8_VD
