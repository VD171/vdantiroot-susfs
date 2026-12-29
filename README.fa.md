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

تعریف‌های **SUSFS** (و تنها همان‌ها)، استخراج‌شده از یک ماژول خصوصی بزرگ‌تر و به‌صورت مستقل به‌عنوان مرجع به اشتراک گذاشته شده‌اند.
شامل `add_sus_path`، `add_sus_map`، `add_sus_kstat`،
`enable_avc_log_spoofing`، `hide_sus_mnts` و مسیرهای sdcard است.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · فارسی · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## نحوه کار

`susfs.sh` به‌طور خودکار تشخیص می‌دهد کدام گونهٔ SUSFS حاضر است و فرمان‌ها را مسیریابی می‌کند:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` و `add_sus_kstat` از طریق گره‌های `/proc/susfs_*` اعمال می‌شوند. بقیهٔ دستورها همچنان باینری `ksu_susfs` را فراخوانی می‌کنند.
- **Classic** (susfs4ksu از طریق `ksu_susfs`): همه چیز را از طریق باینری `ksu_susfs` اعمال می‌کند.
- **None**: به یک عملیات بی‌اثر (no-op) تبدیل می‌شود.

## وابستگی‌های محیط

این یک اسکریپت مستقل نیست، بلکه گزیده‌ای است که **درون** ماژول اجرا می‌شود، پس انتظار دارد:

- `$BIN`، دایرکتوری‌ای که باینری `ksu_susfs` در آن قرار دارد.

بلوک `add_sus_map` کتابخانهٔ Zygisk هر ماژول نصب‌شده را به‌طور خودکار کشف می‌کند، بنابراین هیچ فهرست جداگانه‌ای برای هر ماژول نیست که نگهداری شود.
ورودی‌های `add_sus_path` را مطابق مسیرهایی که می‌خواهید پنهان شوند تنظیم کنید.

## جایگزین

اگر مال خودتان را ندارید، **BRENE** یک جایگزین است:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## عامل‌های هوش مصنوعی

مشارکت‌کنندگان هوش مصنوعی و عامل‌ها خوش‌آمدند و به همان معیار بازبینی انسان‌ها پایبندند. این یک اسکریپت واحد و خودبسندهٔ POSIX `sh`
است، پس آن را از نظر گویش تمیز نگه دارید (`sh -n` باید عبور کند) و پیش از تغییر منطق پنهان‌سازی،
[Wiki](../../wiki) را بخوانید.

## مستندات

مستندات کامل در [Wiki](../../wiki) قرار دارد، یک صفحه برای هر زبان.

هر صفحهٔ ویکی نیز به همهٔ زبان‌های پشتیبانی‌شده ترجمه شده است، زبان خود را از کلیدِ تعویض بالای هر صفحه انتخاب کنید.

## همچنین ببینید

برای هر ماژول عمومی VD171، [کاتالوگ کامل VD-Modules](https://github.com/VD171/VD-Modules) را ببینید.

## تماس‌ها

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

## مجوز

vdantiroot-susfs تحت مجوز MIT منتشر شده است. [LICENSE](LICENSE) را ببینید.

## علائم تجاری

Android، KernelSU، APatch، Magisk و SUSFS متعلق به مالکان مربوطهٔ خود هستند. این پروژه نه وابسته به آن‌ها است و نه مورد تأیید آن‌ها.

## برچسب‌ها

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **برای دریافت به‌روزرسانی‌ها به کانال بپیوندید:** @Priv8_VD https://t.me/Priv8_VD
