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

Определения **SUSFS** (и только они), извлечённые из более крупного приватного модуля и
опубликованные отдельно в качестве справочника. Охватывает `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` и пути sdcard.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · Русский · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## Как это работает

`susfs.sh` автоматически определяет, какой вариант SUSFS присутствует, и направляет команды:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` и `add_sus_kstat` работают через узлы `/proc/susfs_*`. Остальные команды по-прежнему вызывают бинарный файл `ksu_susfs`.
- **Classic** (susfs4ksu через `ksu_susfs`): применяет всё через бинарник `ksu_susfs`.
- **None**: становится пустой операцией.

## Зависимости окружения

Это не самостоятельный скрипт, это выдержка, которая выполняется **внутри** модуля, поэтому она ожидает:

- `$BIN`, каталог, в котором находится бинарник `ksu_susfs`.

Блок `add_sus_map` автоматически обнаруживает библиотеку Zygisk каждого установленного модуля, поэтому
нет списка по модулям, который нужно поддерживать. Настройте записи `add_sus_path` на пути, которые вы хотите скрыть.

## Альтернатива

Если у вас нет своего, **BRENE** является альтернативой:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## ИИ-агенты

Вклад ИИ и агентов приветствуется и оценивается по той же планке проверки, что и у людей. Это один
самостоятельный скрипт POSIX `sh`, поэтому сохраняйте его чистым в плане диалекта (`sh -n` должен проходить) и прочитайте
[Wiki](../../wiki), прежде чем менять логику сокрытия.

## Документация

Полная документация находится в [Wiki](../../wiki), по одной странице на язык.

Каждая страница вики также переведена на все поддерживаемые языки, выберите свой в переключателе вверху каждой страницы.

## Смотрите также

Смотрите полный [каталог VD-Modules](https://github.com/VD171/VD-Modules) со всеми публичными модулями VD171.

## Контакты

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

## Лицензия

vdantiroot-susfs распространяется по лицензии MIT. См. [LICENSE](LICENSE).

## Товарные знаки

Android, KernelSU, APatch, Magisk и SUSFS принадлежат их соответствующим владельцам. Этот проект не связан с ними и не одобрен ими.

## Теги

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **Подпишитесь на канал для обновлений:** @Priv8_VD https://t.me/Priv8_VD
