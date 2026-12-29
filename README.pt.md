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

As definições do **SUSFS** (e somente elas), extraídas de um módulo privado maior e compartilhadas
de forma independente como referência. Cobre `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` e os caminhos do sdcard.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · Português · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## Como funciona

`susfs.sh` detecta automaticamente qual variante do SUSFS está presente e roteia os comandos:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` e `add_sus_kstat` passam pelos nós `/proc/susfs_*`. Os outros comandos continuam chamando o binário `ksu_susfs`.
- **Classic** (susfs4ksu via `ksu_susfs`): aplica tudo através do binário `ksu_susfs`.
- **None**: vira uma operação nula.

## Dependências de ambiente

Isto não é um script independente, é um excerto que roda **dentro** do módulo, então ele espera:

- `$BIN`, o diretório onde fica o binário `ksu_susfs`.

O bloco `add_sus_map` descobre automaticamente a biblioteca Zygisk de cada módulo instalado, então
não há nenhuma lista por módulo para manter. Ajuste as entradas `add_sus_path` para os caminhos que você quer ocultar.

## Alternativa

Se você não tem o seu, o **BRENE** é uma alternativa:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## Agentes de IA

Colaboradores de IA e agentes são bem-vindos, sujeitos ao mesmo nível de revisão que os humanos. Este
é um único script POSIX `sh` autônomo, então mantenha-o limpo quanto ao dialeto (`sh -n` precisa passar) e leia o
[Wiki](../../wiki) antes de alterar a lógica de ocultação.

## Documentação

A documentação completa vive no [Wiki](../../wiki), uma página por idioma.

Cada página do wiki também é traduzida para todos os idiomas suportados, escolha o seu no seletor no topo de cada página.

## Veja também

Veja o [catálogo completo do VD-Modules](https://github.com/VD171/VD-Modules) para todos os módulos públicos do VD171.

## Contatos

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

## Licença

vdantiroot-susfs é licenciado sob a Licença MIT. Veja [LICENSE](LICENSE).

## Marcas registradas

Android, KernelSU, APatch, Magisk e SUSFS pertencem aos seus respectivos proprietários. Este projeto não é afiliado a eles nem endossado por eles.

## Etiquetas

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **Entre no canal para receber atualizações:** @Priv8_VD https://t.me/Priv8_VD
