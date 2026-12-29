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

คำนิยาม **SUSFS** (และเฉพาะคำนิยามเหล่านั้น) ที่สกัดออกมาจากโมดูลส่วนตัวที่ใหญ่กว่าและแชร์แบบแยกเดี่ยวเพื่อใช้อ้างอิง
ครอบคลุม `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` และพาธ sdcard

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · ไทย · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## วิธีการทำงาน

`susfs.sh` จะตรวจจับโดยอัตโนมัติว่ามี SUSFS รูปแบบใดอยู่ และกำหนดเส้นทางคำสั่ง:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` และ `add_sus_kstat` ทำงานผ่านโหนด `/proc/susfs_*` ส่วนคำสั่งอื่นยังคงเรียกใช้ไบนารี `ksu_susfs`
- **Classic** (susfs4ksu ผ่าน `ksu_susfs`): ใช้ทุกอย่างผ่านไบนารี `ksu_susfs`
- **None**: กลายเป็น no-op

## สิ่งที่ต้องมีในสภาพแวดล้อม

นี่ไม่ใช่สคริปต์แบบแยกเดี่ยว แต่เป็นข้อความที่ตัดตอนมาซึ่งทำงาน**ภายใน**โมดูล ดังนั้นจึงคาดหวังว่า:

- `$BIN` ไดเรกทอรีที่ไบนารี `ksu_susfs` อยู่

บล็อก `add_sus_map` จะค้นพบไลบรารี Zygisk ของทุกโมดูลที่ติดตั้งโดยอัตโนมัติ จึงไม่มีรายการแยกต่อโมดูลที่ต้องดูแล
ปรับรายการ `add_sus_path` ให้ตรงกับพาธที่คุณต้องการซ่อน

## ทางเลือก

หากคุณไม่มีของตัวเอง **BRENE** เป็นทางเลือก:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## เอเจนต์ AI

ยินดีรับผู้มีส่วนร่วมที่เป็น AI และเอเจนต์ โดยยึดมาตรฐานการตรวจทานเดียวกับมนุษย์ นี่เป็นสคริปต์ POSIX `sh` แบบครบในตัวเพียงไฟล์เดียว
ดังนั้นโปรดรักษาให้สะอาดในเชิงภาษาถิ่น (`sh -n` ต้องผ่าน) และอ่าน [Wiki](../../wiki) ก่อนเปลี่ยนตรรกะการซ่อน

## เอกสาร

เอกสารฉบับเต็มอยู่ใน [Wiki](../../wiki) หนึ่งหน้าต่อหนึ่งภาษา

ทุกหน้าวิกิยังแปลเป็นทุกภาษาที่รองรับด้วย เลือกภาษาของคุณจากตัวสลับที่ด้านบนของแต่ละหน้า

## ดูเพิ่มเติม

ดู [แคตตาล็อก VD-Modules](https://github.com/VD171/VD-Modules) ฉบับเต็มสำหรับทุกโมดูลสาธารณะของ VD171

## การติดต่อ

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

## สัญญาอนุญาต

vdantiroot-susfs ได้รับอนุญาตภายใต้สัญญาอนุญาต MIT ดู [LICENSE](LICENSE)

## เครื่องหมายการค้า

Android, KernelSU, APatch, Magisk และ SUSFS เป็นของเจ้าของที่เกี่ยวข้องตามลำดับ โครงการนี้ไม่ได้มีส่วนเกี่ยวข้องกับหรือได้รับการรับรองจากพวกเขา

## แท็ก

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **เข้าร่วมช่องเพื่อรับการอัปเดต:** @Priv8_VD https://t.me/Priv8_VD
