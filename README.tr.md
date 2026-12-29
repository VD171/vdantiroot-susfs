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

**SUSFS** tanımları (ve yalnızca onlar), daha büyük bir özel modülden çıkarılmış ve referans olarak
bağımsız biçimde paylaşılmıştır. `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` ve sdcard yollarını kapsar.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · Türkçe · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## Nasıl çalışır

`susfs.sh`, hangi SUSFS varyantının mevcut olduğunu otomatik olarak algılar ve komutları yönlendirir:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` ve `add_sus_kstat`, `/proc/susfs_*` düğümleri üzerinden çalışır. Diğer komutlar hâlâ `ksu_susfs` ikili dosyasını çağırır.
- **Classic** (`ksu_susfs` üzerinden susfs4ksu): her şeyi `ksu_susfs` ikili dosyası üzerinden uygular.
- **None**: işlemsiz (no-op) hâline gelir.

## Ortam bağımlılıkları

Bu bağımsız bir betik değildir, modülün **içinde** çalışan bir alıntıdır, bu yüzden şunu bekler:

- `$BIN`, `ksu_susfs` ikili dosyasının bulunduğu dizin.

`add_sus_map` bloğu, kurulu her modülün Zygisk kütüphanesini otomatik olarak keşfeder, bu nedenle modül
başına tutulacak bir liste yoktur. `add_sus_path` girdilerini gizlemek istediğiniz yollara göre ayarlayın.

## Alternatif

Kendinize ait olanı yoksa **BRENE** bir alternatiftir:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## Yapay zekâ ajanları

Yapay zekâ ve ajan katkıları, insanlarla aynı inceleme çıtasına tabi olarak memnuniyetle karşılanır. Bu,
tek ve bağımsız bir POSIX `sh` betiğidir, bu yüzden onu lehçe açısından temiz tutun (`sh -n` geçmelidir) ve gizleme mantığını değiştirmeden önce
[Wiki](../../wiki)'yi okuyun.

## Belgeler

Tüm belgeler [Wiki](../../wiki)'de, her dil için bir sayfa olarak bulunur.

Her wiki sayfası desteklenen tüm dillere de çevrilmiştir, kendinizinkini her sayfanın üstündeki geçiş aracından seçin.

## Ayrıca bakınız

Tüm herkese açık VD171 modülleri için [VD-Modules kataloğunun tamamına](https://github.com/VD171/VD-Modules) bakın.

## İletişim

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

## Lisans

vdantiroot-susfs, MIT Lisansı altında lisanslanmıştır. Bkz. [LICENSE](LICENSE).

## Ticari markalar

Android, KernelSU, APatch, Magisk ve SUSFS kendi sahiplerine aittir. Bu proje onlarla bağlantılı değildir ve onlar tarafından desteklenmemektedir.

## Etiketler

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **Güncellemeler için kanala katılın:** @Priv8_VD https://t.me/Priv8_VD
