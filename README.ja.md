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

より大きなプライベートモジュールから抽出し、リファレンスとして単体で共有した **SUSFS** 定義（それのみ）。
`add_sus_path`、`add_sus_map`、`add_sus_kstat`、
`enable_avc_log_spoofing`、`hide_sus_mnts`、および sdcard のパスをカバーします。

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · 日本語 · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## 仕組み

`susfs.sh` は、どの SUSFS バリアントが存在するかを自動検出してコマンドを振り分けます：

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm))：`add_sus_path` と `add_sus_kstat` は `/proc/susfs_*` ノードを経由します。その他のコマンドは引き続き `ksu_susfs` バイナリを呼び出します。
- **Classic**（`ksu_susfs` 経由の susfs4ksu）：すべてを `ksu_susfs` バイナリを通じて適用します。
- **None**：no-op になります。

## 動作環境の依存関係

これは単体のスクリプトではなく、モジュールの**内部**で動作する抜粋なので、以下を前提とします：

- `$BIN`、`ksu_susfs` バイナリが置かれているディレクトリ。

`add_sus_map` ブロックは、インストールされている各モジュールの Zygisk ライブラリを自動的に検出するため、
モジュールごとのリストを維持する必要はありません。`add_sus_path` のエントリを、隠したいパスに合わせて調整してください。

## 代替

自分のものを持っていない場合、**BRENE** が代替になります：
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## AI エージェント

AI とエージェントによる貢献は歓迎され、人間と同じレビュー基準が適用されます。これは単一の自己完結型 POSIX `sh`
スクリプトなので、方言的にクリーンに保ち（`sh -n` が通る必要があります）、隠蔽ロジックを変更する前に
[Wiki](../../wiki) を読んでください。

## ドキュメント

完全なドキュメントは [Wiki](../../wiki) にあり、言語ごとに 1 ページです。

各 wiki ページはサポートされているすべての言語にも翻訳されています。各ページ上部の切り替えからご自分の言語を選んでください。

## 関連項目

すべての公開 VD171 モジュールについては、[VD-Modules カタログ](https://github.com/VD171/VD-Modules)の全体をご覧ください。

## 連絡先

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

## ライセンス

vdantiroot-susfs は MIT ライセンスの下でライセンスされています。[LICENSE](LICENSE) を参照してください。

## 商標

Android、KernelSU、APatch、Magisk、SUSFS はそれぞれの所有者に帰属します。本プロジェクトはそれらと提携しておらず、またそれらから承認されていません。

## タグ

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **更新はチャンネルに参加してください：** @Priv8_VD https://t.me/Priv8_VD
