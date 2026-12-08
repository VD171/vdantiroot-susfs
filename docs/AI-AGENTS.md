<!--
  ======================================================================
   VDANTIROOT-SUSFS  ::  SUSFS definitions
   The SUSFS definitions (and only those) extracted from a larger private
   module, shared standalone as a reference.

   Copyright (C) 2026  VD171
   SPDX-License-Identifier: MIT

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

# AI agents

`vdantiroot-susfs` is a small, self-contained reference: one POSIX `sh` script (`susfs.sh`) that applies
a set of SUSFS definitions. AI and agent contributors are welcome, held to the same review bar as human
contributors.

## Working on this script

- It is **POSIX `sh`** (runs under mksh, busybox and toybox on device). `sh -n susfs.sh` must pass, and
  no bashisms beyond `local`.
- It is an **excerpt that runs inside a module**, not a standalone or flashable module. It expects `$BIN`
  (the directory where the `ksu_susfs` binary lives) in the environment.
- The `add_sus_map` block **auto-discovers** every installed module's Zygisk library, so it stays
  generic. Keep it that way, never hardcode a personal module list.

## Review bar

- Keep the hiding definitions **generic and portable**, never tied to one person's setup.
- Preserve the banner and the MIT header on every authored file.
- No em-dash, and no `" - "` or `"; "` as a clause separator, in any language.
- Read the [Wiki](../../wiki) before changing the hiding logic.

## Opsec

This is a **public** repo. It carries only the generic SUSFS definitions, deliberately decoupled from a
larger private module. Never add, name, or describe anything else from that private module. The only
project name used here is the repo's own, `vdantiroot-susfs`.

---

📣 **Join the channel for updates:** @Priv8_VD https://t.me/Priv8_VD
