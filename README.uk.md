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

Визначення **SUSFS** (і лише вони), вилучені з більшого приватного модуля та опубліковані окремо
як довідка. Охоплює `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` та шляхи sdcard.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · Українська · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## Як це працює

`susfs.sh` автоматично визначає, який варіант SUSFS присутній, і маршрутизує команди:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` і `add_sus_kstat` працюють через вузли `/proc/susfs_*`. Решта команд і далі викликають бінарний файл `ksu_susfs`.
- **Classic** (susfs4ksu через `ksu_susfs`): застосовує все через бінарник `ksu_susfs`.
- **None**: стає порожньою операцією.

## Залежності середовища

Це не самостійний скрипт, це витяг, який виконується **всередині** модуля, тож він очікує:

- `$BIN`, каталог, де знаходиться бінарник `ksu_susfs`.

Блок `add_sus_map` автоматично виявляє бібліотеку Zygisk кожного встановленого модуля, тож немає списку
за модулями, який треба підтримувати. Налаштуйте записи `add_sus_path` на шляхи, які ви хочете приховати.

## Альтернатива

Якщо у вас немає власного, **BRENE** є альтернативою:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## Агенти ШІ

Внесок ШІ та агентів вітається та оцінюється за тією ж планкою перевірки, що й у людей. Це один
самостійний скрипт POSIX `sh`, тож тримайте його чистим щодо діалекту (`sh -n` має проходити) і прочитайте
[Wiki](../../wiki), перш ніж змінювати логіку приховування.

## Документація

Повна документація міститься у [Wiki](../../wiki), по одній сторінці на мову.

Кожна сторінка вікі також перекладена всіма підтримуваними мовами, оберіть свою у перемикачі вгорі кожної сторінки.

## Дивіться також

Дивіться повний [каталог VD-Modules](https://github.com/VD171/VD-Modules) з усіма публічними модулями VD171.

## Контакти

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

## Ліцензія

vdantiroot-susfs ліцензовано за ліцензією MIT. Див. [LICENSE](LICENSE).

## Торгові марки

Android, KernelSU, APatch, Magisk та SUSFS належать їхнім відповідним власникам. Цей проєкт не пов'язаний з ними та не схвалений ними.

## Теги

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **Приєднуйтесь до каналу для оновлень:** @Priv8_VD https://t.me/Priv8_VD
