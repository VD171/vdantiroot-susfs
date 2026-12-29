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

더 큰 비공개 모듈에서 추출하여 참고용으로 독립적으로 공유한 **SUSFS** 정의(그것만).
`add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` 및 sdcard 경로를 다룹니다.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · 한국어 · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## 작동 방식

`susfs.sh`는 어떤 SUSFS 변형이 있는지 자동으로 감지하여 명령을 라우팅합니다:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path`와 `add_sus_kstat`은 `/proc/susfs_*` 노드를 거칩니다. 나머지 명령은 여전히 `ksu_susfs` 바이너리를 호출합니다.
- **Classic** (`ksu_susfs`를 통한 susfs4ksu): 모든 것을 `ksu_susfs` 바이너리를 통해 적용합니다.
- **None**: no-op이 됩니다.

## 환경 의존성

이것은 독립 실행형 스크립트가 아니라 모듈 **내부**에서 실행되는 발췌이므로 다음을 기대합니다:

- `$BIN`, `ksu_susfs` 바이너리가 있는 디렉터리.

`add_sus_map` 블록은 설치된 모든 모듈의 Zygisk 라이브러리를 자동으로 검색하므로 모듈별로 유지해야 할
목록이 없습니다. `add_sus_path` 항목을 숨기려는 경로에 맞게 조정하세요.

## 대안

자신의 것이 없다면 **BRENE**가 대안입니다:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## AI 에이전트

AI 및 에이전트 기여자를 환영하며, 사람과 동일한 검토 기준이 적용됩니다. 이것은 하나의 독립적인 POSIX `sh`
스크립트이므로 방언 측면에서 깨끗하게 유지하고(`sh -n`이 통과해야 함) 숨김 로직을 변경하기 전에
[Wiki](../../wiki)를 읽으세요.

## 문서

전체 문서는 [Wiki](../../wiki)에 있으며, 언어당 한 페이지입니다.

모든 wiki 페이지는 지원되는 모든 언어로도 번역되어 있으니, 각 페이지 상단의 전환기에서 원하는 언어를 선택하세요.

## 함께 보기

모든 공개 VD171 모듈은 전체 [VD-Modules 카탈로그](https://github.com/VD171/VD-Modules)를 참조하세요.

## 연락처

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

## 라이선스

vdantiroot-susfs는 MIT 라이선스에 따라 라이선스가 부여됩니다. [LICENSE](LICENSE)를 참조하세요.

## 상표

Android, KernelSU, APatch, Magisk 및 SUSFS는 각자의 소유자에게 귀속됩니다. 이 프로젝트는 그들과 제휴하거나 그들의 보증을 받지 않았습니다.

## 태그

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **업데이트를 받으려면 채널에 참여하세요:** @Priv8_VD https://t.me/Priv8_VD
