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

Các định nghĩa **SUSFS** (và chỉ những định nghĩa đó), được trích xuất từ một mô-đun riêng tư lớn hơn
và chia sẻ độc lập để tham khảo. Bao gồm `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` và các đường dẫn sdcard.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · Tiếng Việt · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## Cách hoạt động

`susfs.sh` tự động phát hiện biến thể SUSFS nào đang hiện diện và định tuyến các lệnh:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` và `add_sus_kstat` đi qua các nút `/proc/susfs_*`. Các lệnh còn lại vẫn gọi tệp nhị phân `ksu_susfs`.
- **Classic** (susfs4ksu qua `ksu_susfs`): áp dụng mọi thứ thông qua tệp nhị phân `ksu_susfs`.
- **None**: trở thành thao tác rỗng (no-op).

## Phụ thuộc môi trường

Đây không phải là một script độc lập, nó là một đoạn trích chạy **bên trong** mô-đun, nên nó yêu cầu:

- `$BIN`, thư mục chứa tệp nhị phân `ksu_susfs`.

Khối `add_sus_map` tự động phát hiện thư viện Zygisk của mọi mô-đun đã cài đặt, nên không có danh sách
theo từng mô-đun nào phải duy trì. Điều chỉnh các mục `add_sus_path` theo các đường dẫn bạn muốn ẩn.

## Giải pháp thay thế

Nếu bạn không có cái của riêng mình, **BRENE** là một giải pháp thay thế:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## Tác nhân AI

Các đóng góp từ AI và tác nhân được hoan nghênh, chịu cùng tiêu chuẩn đánh giá như con người. Đây là
một script POSIX `sh` độc lập duy nhất, vì vậy hãy giữ nó sạch về phương ngữ (`sh -n` phải vượt qua) và đọc
[Wiki](../../wiki) trước khi thay đổi logic ẩn.

## Tài liệu

Tài liệu đầy đủ nằm trong [Wiki](../../wiki), mỗi ngôn ngữ một trang.

Mỗi trang wiki cũng được dịch sang tất cả các ngôn ngữ được hỗ trợ, hãy chọn ngôn ngữ của bạn từ bộ chuyển đổi ở đầu mỗi trang.

## Xem thêm

Xem toàn bộ [danh mục VD-Modules](https://github.com/VD171/VD-Modules) để biết mọi mô-đun công khai của VD171.

## Liên hệ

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

## Giấy phép

vdantiroot-susfs được cấp phép theo Giấy phép MIT. Xem [LICENSE](LICENSE).

## Thương hiệu

Android, KernelSU, APatch, Magisk và SUSFS thuộc về các chủ sở hữu tương ứng của chúng. Dự án này không liên kết với hoặc được chứng thực bởi họ.

## Thẻ

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **Tham gia kênh để nhận cập nhật:** @Priv8_VD https://t.me/Priv8_VD
