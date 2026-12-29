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

De **SUSFS**-definities (en alleen die), geëxtraheerd uit een grotere privémodule en zelfstandig
gedeeld als referentie. Dekt `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` en de sdcard-paden.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · Nederlands · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## Hoe het werkt

`susfs.sh` detecteert automatisch welke SUSFS-variant aanwezig is en routeert de commando's:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` en `add_sus_kstat` lopen via de `/proc/susfs_*`-nodes. De overige opdrachten roepen nog steeds de binary `ksu_susfs` aan.
- **Classic** (susfs4ksu via `ksu_susfs`): past alles toe via de `ksu_susfs`-binary.
- **None**: wordt een no-op.

## Omgevingsafhankelijkheden

Dit is geen zelfstandig script, het is een fragment dat **binnen** de module draait, dus het verwacht:

- `$BIN`, de map waar de `ksu_susfs`-binary staat.

Het `add_sus_map`-blok ontdekt automatisch de Zygisk-bibliotheek van elke geïnstalleerde module, dus er is
geen lijst per module om bij te houden. Pas de `add_sus_path`-vermeldingen aan op de paden die je wilt verbergen.

## Alternatief

Als je er zelf geen hebt, is **BRENE** een alternatief:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## AI-agents

AI- en agentbijdragers zijn welkom, gehouden aan dezelfde beoordelingslat als mensen. Dit is één op zichzelf
staand POSIX-`sh`-script, dus houd het dialectschoon (`sh -n` moet slagen) en lees de
[Wiki](../../wiki) voordat je de verberglogica wijzigt.

## Documentatie

De volledige documentatie bevindt zich in de [Wiki](../../wiki), één pagina per taal.

Elke wiki-pagina is ook vertaald naar alle ondersteunde talen, kies de jouwe in de schakelaar bovenaan elke pagina.

## Zie ook

Zie de [volledige VD-Modules-catalogus](https://github.com/VD171/VD-Modules) voor elke openbare VD171-module.

## Contacten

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

## Licentie

vdantiroot-susfs valt onder de MIT-licentie. Zie [LICENSE](LICENSE).

## Handelsmerken

Android, KernelSU, APatch, Magisk en SUSFS behoren toe aan hun respectieve eigenaren. Dit project is niet aan hen gelieerd of door hen onderschreven.

## Labels

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **Word lid van het kanaal voor updates:** @Priv8_VD https://t.me/Priv8_VD
