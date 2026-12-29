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

Definice **SUSFS** (a pouze ty), vyňaté z většího soukromého modulu a sdílené samostatně jako
reference. Pokrývá `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` a cesty sdcard.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · Čeština · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## Jak to funguje

`susfs.sh` automaticky zjistí, která varianta SUSFS je přítomna, a směruje příkazy:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` a `add_sus_kstat` jdou přes uzly `/proc/susfs_*`. Ostatní příkazy dál volají binárku `ksu_susfs`.
- **Classic** (susfs4ksu přes `ksu_susfs`): aplikuje vše přes binárku `ksu_susfs`.
- **None**: stává se prázdnou operací.

## Závislosti prostředí

Toto není samostatný skript, je to výňatek, který běží **uvnitř** modulu, takže očekává:

- `$BIN`, adresář, kde se nachází binárka `ksu_susfs`.

Blok `add_sus_map` automaticky objeví knihovnu Zygisk každého nainstalovaného modulu, takže není třeba
udržovat žádný seznam pro jednotlivé moduly. Upravte položky `add_sus_path` na cesty, které chcete skrýt.

## Alternativa

Pokud vlastní nemáte, **BRENE** je alternativa:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## AI agenti

Přispěvatelé z řad AI a agentů jsou vítáni a podléhají stejné laťce kontroly jako lidé. Toto je jeden
samostatný skript POSIX `sh`, takže ho udržujte dialektově čistý (`sh -n` musí projít) a před změnou logiky skrývání si přečtěte
[Wiki](../../wiki).

## Dokumentace

Úplná dokumentace se nachází ve [Wiki](../../wiki), jedna stránka na jazyk.

Každá stránka wiki je také přeložena do všech podporovaných jazyků, vyberte si tu svou v přepínači v horní části každé stránky.

## Viz také

Viz úplný [katalog VD-Modules](https://github.com/VD171/VD-Modules) se všemi veřejnými moduly VD171.

## Kontakty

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

## Licence

vdantiroot-susfs je licencován pod licencí MIT. Viz [LICENSE](LICENSE).

## Ochranné známky

Android, KernelSU, APatch, Magisk a SUSFS patří svým příslušným vlastníkům. Tento projekt s nimi není spojen ani jimi není podporován.

## Štítky

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **Připojte se ke kanálu pro aktualizace:** @Priv8_VD https://t.me/Priv8_VD
