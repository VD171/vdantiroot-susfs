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

从一个更大的私有模块中提取、作为参考独立共享的 **SUSFS** 定义（且仅此部分）。涵盖
`add_sus_path`、`add_sus_map`、`add_sus_kstat`、
`enable_avc_log_spoofing`、`hide_sus_mnts` 以及 sdcard 路径。

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · 中文

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## 工作原理

`susfs.sh` 会自动检测存在哪种 SUSFS 变体并路由命令：

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm))：`add_sus_path` 和 `add_sus_kstat` 通过 `/proc/susfs_*` 节点执行。其他命令仍然调用 `ksu_susfs` 二进制文件。
- **Classic**（通过 `ksu_susfs` 的 susfs4ksu）：通过 `ksu_susfs` 二进制文件应用一切。
- **None**：变为空操作（no-op）。

## 环境依赖

这不是一个独立脚本，而是在模块**内部**运行的摘录，因此它期望：

- `$BIN`，`ksu_susfs` 二进制文件所在的目录。

`add_sus_map` 块会自动发现每个已安装模块的 Zygisk 库，因此无需维护任何按模块的列表。请根据你想隐藏的路径调整 `add_sus_path` 条目。

## 替代方案

如果你没有自己的，**BRENE** 是一个替代方案：
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## AI 代理

欢迎 AI 和代理贡献者，其审核标准与人类相同。这是一个独立完整的 POSIX `sh` 脚本，因此请保持方言整洁（`sh -n` 必须通过），并在更改隐藏逻辑之前阅读 [Wiki](../../wiki)。

## 文档

完整文档位于 [Wiki](../../wiki)，每种语言一页。

每个 wiki 页面也翻译成所有受支持的语言，请从每页顶部的切换器中选择你的语言。

## 另见

有关所有公开的 VD171 模块，请参阅完整的 [VD-Modules 目录](https://github.com/VD171/VD-Modules)。

## 联系方式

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

## 许可证

vdantiroot-susfs 基于 MIT 许可证授权。参见 [LICENSE](LICENSE)。

## 商标

Android、KernelSU、APatch、Magisk 和 SUSFS 归其各自所有者所有。本项目与它们无关，也未获得它们的认可。

## 标签

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **加入频道以获取更新：** @Priv8_VD https://t.me/Priv8_VD
