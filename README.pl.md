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

Definicje **SUSFS** (i tylko one), wyodrębnione z większego prywatnego modułu i udostępnione
samodzielnie jako punkt odniesienia. Obejmuje `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` oraz ścieżki sdcard.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · Polski · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## Jak to działa

`susfs.sh` automatycznie wykrywa, który wariant SUSFS jest obecny, i kieruje polecenia:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` i `add_sus_kstat` działają przez węzły `/proc/susfs_*`. Pozostałe polecenia nadal wywołują plik binarny `ksu_susfs`.
- **Classic** (susfs4ksu przez `ksu_susfs`): stosuje wszystko poprzez binarkę `ksu_susfs`.
- **None**: staje się operacją pustą.

## Zależności środowiska

To nie jest samodzielny skrypt, to fragment działający **wewnątrz** modułu, więc oczekuje:

- `$BIN`, katalogu, w którym znajduje się binarka `ksu_susfs`.

Blok `add_sus_map` automatycznie wykrywa bibliotekę Zygisk każdego zainstalowanego modułu, więc nie ma
listy dla poszczególnych modułów do utrzymywania. Dostosuj wpisy `add_sus_path` do ścieżek, które chcesz ukryć.

## Alternatywa

Jeśli nie masz własnego, **BRENE** jest alternatywą:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## Agenci AI

Wkład AI i agentów jest mile widziany, z tą samą poprzeczką przeglądu co u ludzi. To jeden samodzielny
skrypt POSIX `sh`, więc utrzymuj go czystym dialektowo (`sh -n` musi przejść) i przeczytaj
[Wiki](../../wiki) przed zmianą logiki ukrywania.

## Dokumentacja

Pełna dokumentacja znajduje się w [Wiki](../../wiki), jedna strona na język.

Każda strona wiki jest również przetłumaczona na wszystkie obsługiwane języki, wybierz swój w przełączniku na górze każdej strony.

## Zobacz także

Zobacz pełny [katalog VD-Modules](https://github.com/VD171/VD-Modules) ze wszystkimi publicznymi modułami VD171.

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

## Licencja

vdantiroot-susfs jest objęty licencją MIT. Zobacz [LICENSE](LICENSE).

## Znaki towarowe

Android, KernelSU, APatch, Magisk i SUSFS należą do swoich odpowiednich właścicieli. Ten projekt nie jest z nimi powiązany ani przez nich wspierany.

## Tagi

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **Dołącz do kanału po aktualizacje:** @Priv8_VD https://t.me/Priv8_VD
