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

**SUSFS**-definitionerna (och endast dessa), extraherade ur en större privat modul och delade
fristående som referens. Täcker `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` och sdcard-sökvägarna.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · Svenska · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## Så fungerar det

`susfs.sh` upptäcker automatiskt vilken SUSFS-variant som finns och dirigerar kommandona:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` och `add_sus_kstat` går via `/proc/susfs_*`-noderna. Övriga kommandon anropar fortfarande binären `ksu_susfs`.
- **Classic** (susfs4ksu via `ksu_susfs`): tillämpar allt via binären `ksu_susfs`.
- **None**: blir en no-op.

## Miljöberoenden

Detta är inget fristående skript, det är ett utdrag som körs **inuti** modulen, så det förväntar sig:

- `$BIN`, katalogen där binären `ksu_susfs` finns.

`add_sus_map`-blocket upptäcker automatiskt Zygisk-biblioteket för varje installerad modul, så det finns
ingen lista per modul att underhålla. Justera `add_sus_path`-posterna till de sökvägar du vill dölja.

## Alternativ

Om du inte har en egen är **BRENE** ett alternativ:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## AI-agenter

AI- och agentbidrag är välkomna och hålls till samma granskningsnivå som människor. Detta är ett enda
fristående POSIX-`sh`-skript, så håll det dialektrent (`sh -n` måste passera) och läs
[Wiki](../../wiki) innan du ändrar döljningslogiken.

## Dokumentation

Den fullständiga dokumentationen finns i [Wiki](../../wiki), en sida per språk.

Varje wiki-sida är också översatt till alla språk som stöds, välj din i växlaren högst upp på varje sida.

## Se även

Se hela [VD-Modules-katalogen](https://github.com/VD171/VD-Modules) för alla offentliga VD171-moduler.

## Kontakter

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

## Licens

vdantiroot-susfs är licensierat under MIT-licensen. Se [LICENSE](LICENSE).

## Varumärken

Android, KernelSU, APatch, Magisk och SUSFS tillhör sina respektive ägare. Detta projekt är varken anslutet till eller stött av dem.

## Taggar

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **Gå med i kanalen för uppdateringar:** @Priv8_VD https://t.me/Priv8_VD
