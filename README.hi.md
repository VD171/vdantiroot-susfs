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

**SUSFS** परिभाषाएँ (और केवल वही), एक बड़े निजी मॉड्यूल से निकाली गईं और संदर्भ के रूप में स्वतंत्र रूप से साझा की गईं।
`add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` और sdcard पाथ को कवर करती हैं।

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · हिन्दी · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## यह कैसे काम करता है

`susfs.sh` स्वचालित रूप से पता लगाता है कि कौन-सा SUSFS वैरिएंट मौजूद है और कमांड को रूट करता है:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` और `add_sus_kstat` `/proc/susfs_*` नोड्स के माध्यम से जाते हैं। बाकी कमांड अब भी `ksu_susfs` बाइनरी को कॉल करते हैं।
- **Classic** (`ksu_susfs` के माध्यम से susfs4ksu): सब कुछ `ksu_susfs` बाइनरी के माध्यम से लागू करता है।
- **None**: एक no-op बन जाता है।

## पर्यावरण निर्भरताएँ

यह कोई स्वतंत्र स्क्रिप्ट नहीं है, यह एक अंश है जो मॉड्यूल के **अंदर** चलता है, इसलिए यह अपेक्षा करता है:

- `$BIN`, वह डायरेक्टरी जहाँ `ksu_susfs` बाइनरी रहती है।

`add_sus_map` ब्लॉक हर स्थापित मॉड्यूल की Zygisk लाइब्रेरी को स्वचालित रूप से खोज लेता है, इसलिए प्रति-मॉड्यूल बनाए रखने के लिए
कोई सूची नहीं है। जिन पाथ को आप छिपाना चाहते हैं उनके अनुसार `add_sus_path` प्रविष्टियाँ समायोजित करें।

## विकल्प

यदि आपके पास अपना नहीं है, तो **BRENE** एक विकल्प है:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## AI एजेंट

AI और एजेंट योगदानकर्ताओं का स्वागत है, जिन पर मनुष्यों के समान ही समीक्षा मानक लागू होता है। यह एक अकेली, स्वयं-निहित POSIX `sh`
स्क्रिप्ट है, इसलिए इसे बोली के लिहाज़ से साफ़ रखें (`sh -n` पास होना चाहिए) और छिपाने के तर्क को बदलने से पहले
[Wiki](../../wiki) पढ़ें।

## दस्तावेज़ीकरण

पूरा दस्तावेज़ीकरण [Wiki](../../wiki) में है, प्रति भाषा एक पृष्ठ।

हर विकी पृष्ठ सभी समर्थित भाषाओं में भी अनूदित है, हर पृष्ठ के शीर्ष पर दिए स्विचर से अपनी भाषा चुनें।

## यह भी देखें

हर सार्वजनिक VD171 मॉड्यूल के लिए पूरा [VD-Modules कैटलॉग](https://github.com/VD171/VD-Modules) देखें।

## संपर्क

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

## लाइसेंस

vdantiroot-susfs MIT लाइसेंस के अंतर्गत लाइसेंस प्राप्त है। [LICENSE](LICENSE) देखें।

## ट्रेडमार्क

Android, KernelSU, APatch, Magisk और SUSFS अपने-अपने स्वामियों के हैं। यह परियोजना न तो उनसे संबद्ध है और न ही उनके द्वारा समर्थित है।

## टैग

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **अपडेट के लिए चैनल से जुड़ें:** @Priv8_VD https://t.me/Priv8_VD
