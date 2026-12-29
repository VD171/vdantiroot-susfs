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

تعريفات **SUSFS** (وتلك فقط)، مستخرَجة من وحدة خاصة أكبر ومُشارَكة بشكل مستقل كمرجع.
تغطّي `add_sus_path` و`add_sus_map` و`add_sus_kstat`
و`enable_avc_log_spoofing` و`hide_sus_mnts` ومسارات sdcard.

> **Languages:** [English](README.md) · العربية · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## كيف يعمل

يكتشف `susfs.sh` تلقائيًا أي متغيّر من SUSFS موجود ويوجّه الأوامر:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): يمرّ `add_sus_path` و`add_sus_kstat` عبر عُقد `/proc/susfs_*`، أما بقية الأوامر فما زالت تستدعي الملف التنفيذي `ksu_susfs`.
- **Classic** (susfs4ksu عبر `ksu_susfs`): يطبّق كل شيء عبر الملف الثنائي `ksu_susfs`.
- **None**: يصبح عملية لا تأثير لها (no-op).

## متطلبات البيئة

هذا ليس سكربتًا مستقلًا، بل هو مقتطف يعمل **داخل** الوحدة، لذا يتوقّع:

- `$BIN`، الدليل الذي يوجد فيه الملف الثنائي `ksu_susfs`.

تكتشف كتلة `add_sus_map` تلقائيًا مكتبة Zygisk لكل وحدة مثبّتة، لذا لا توجد قائمة لكل وحدة يجب الاحتفاظ بها.
اضبط إدخالات `add_sus_path` على المسارات التي تريد إخفاءها.

## بديل

إذا لم تكن تملك نسختك الخاصة، فإن **BRENE** بديل:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## وكلاء الذكاء الاصطناعي

مساهمو الذكاء الاصطناعي والوكلاء مرحَّب بهم، ويخضعون لنفس معايير المراجعة المطبّقة على البشر. هذا سكربت POSIX `sh`
واحد ومكتفٍ ذاتيًا، لذا حافظ على نظافته من ناحية اللهجة (يجب أن يمرّ `sh -n`) واقرأ
[Wiki](../../wiki) قبل تغيير منطق الإخفاء.

## التوثيق

التوثيق الكامل موجود في [Wiki](../../wiki)، صفحة واحدة لكل لغة.

كل صفحة ويكي مترجَمة أيضًا إلى جميع اللغات المدعومة، اختر لغتك من المُبدِّل أعلى كل صفحة.

## انظر أيضًا

راجع [كتالوج VD-Modules](https://github.com/VD171/VD-Modules) الكامل لكل وحدة عامة من VD171.

## جهات الاتصال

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

## الرخصة

vdantiroot-susfs مُرخَّص بموجب رخصة MIT. راجع [LICENSE](LICENSE).

## العلامات التجارية

تعود ملكية Android و KernelSU و APatch و Magisk و SUSFS إلى أصحابها المعنيّين. هذا المشروع غير مرتبط بهم ولا معتمَد منهم.

## الوسوم

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **انضم إلى القناة للتحديثات:** @Priv8_VD https://t.me/Priv8_VD
