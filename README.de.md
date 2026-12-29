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

Die **SUSFS**-Definitionen (und nur diese), aus einem größeren privaten Modul extrahiert und eigenständig
als Referenz geteilt. Deckt `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` und die sdcard-Pfade ab.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · Deutsch · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## Funktionsweise

`susfs.sh` erkennt automatisch, welche SUSFS-Variante vorhanden ist, und leitet die Befehle weiter:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` und `add_sus_kstat` laufen über die `/proc/susfs_*`-Knoten. Die übrigen Befehle rufen weiterhin das Binary `ksu_susfs` auf.
- **Classic** (susfs4ksu via `ksu_susfs`): wendet alles über das `ksu_susfs`-Binary an.
- **None**: wird zu einer No-Op.

## Umgebungsabhängigkeiten

Dies ist kein eigenständiges Skript, sondern ein Auszug, der **innerhalb** des Moduls läuft, daher erwartet es:

- `$BIN`, das Verzeichnis, in dem das `ksu_susfs`-Binary liegt.

Der `add_sus_map`-Block erkennt automatisch die Zygisk-Bibliothek jedes installierten Moduls, es gibt also
keine Liste pro Modul zu pflegen. Passe die `add_sus_path`-Einträge an die Pfade an, die du verbergen möchtest.

## Alternative

Wenn du kein eigenes hast, ist **BRENE** eine Alternative:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## KI-Agenten

KI- und Agentenbeiträge sind willkommen und unterliegen demselben Prüfmaßstab wie Menschen. Dies ist ein
einziges eigenständiges POSIX-`sh`-Skript, halte es daher dialektsauber (`sh -n` muss durchlaufen) und lies das
[Wiki](../../wiki), bevor du die Verbergungslogik änderst.

## Dokumentation

Die vollständige Dokumentation befindet sich im [Wiki](../../wiki), eine Seite pro Sprache.

Jede Wiki-Seite ist außerdem in alle unterstützten Sprachen übersetzt, wähle deine im Umschalter oben auf jeder Seite.

## Siehe auch

Siehe den [vollständigen VD-Modules-Katalog](https://github.com/VD171/VD-Modules) für alle öffentlichen VD171-Module.

## Kontakte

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

## Lizenz

vdantiroot-susfs steht unter der MIT-Lizenz. Siehe [LICENSE](LICENSE).

## Markenzeichen

Android, KernelSU, APatch, Magisk und SUSFS gehören ihren jeweiligen Eigentümern. Dieses Projekt ist weder mit ihnen verbunden noch von ihnen unterstützt.

## Schlagwörter

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **Tritt dem Kanal für Updates bei:** @Priv8_VD https://t.me/Priv8_VD
