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

Le definizioni **SUSFS** (e solo quelle), estratte da un modulo privato più grande e condivise
in modo autonomo come riferimento. Copre `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` e i percorsi della sdcard.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · Italiano · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## Come funziona

`susfs.sh` rileva automaticamente quale variante di SUSFS è presente e instrada i comandi:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` e `add_sus_kstat` passano per i nodi `/proc/susfs_*`. Gli altri comandi chiamano ancora il binario `ksu_susfs`.
- **Classic** (susfs4ksu via `ksu_susfs`): applica tutto tramite il binario `ksu_susfs`.
- **None**: diventa un'operazione nulla.

## Dipendenze dell'ambiente

Questo non è uno script autonomo, è un estratto che viene eseguito **all'interno** del modulo, quindi si aspetta:

- `$BIN`, la directory in cui si trova il binario `ksu_susfs`.

Il blocco `add_sus_map` rileva automaticamente la libreria Zygisk di ogni modulo installato, quindi
non c'è alcun elenco per modulo da mantenere. Regola le voci `add_sus_path` sui percorsi che vuoi nascondere.

## Alternativa

Se non possiedi il tuo, **BRENE** è un'alternativa:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## Agenti AI

I contributori IA e agenti sono benvenuti, soggetti allo stesso livello di revisione degli umani. Questo
è un unico script POSIX `sh` autonomo, quindi mantienilo pulito dal punto di vista del dialetto (`sh -n` deve passare) e leggi il
[Wiki](../../wiki) prima di modificare la logica di occultamento.

## Documentazione

La documentazione completa si trova nel [Wiki](../../wiki), una pagina per lingua.

Ogni pagina del wiki è anche tradotta in tutte le lingue supportate, scegli la tua dal selettore in cima a ogni pagina.

## Vedi anche

Consulta il [catalogo completo di VD-Modules](https://github.com/VD171/VD-Modules) per tutti i moduli pubblici di VD171.

## Contatti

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

## Licenza

vdantiroot-susfs è rilasciato sotto Licenza MIT. Vedi [LICENSE](LICENSE).

## Marchi

Android, KernelSU, APatch, Magisk e SUSFS appartengono ai rispettivi proprietari. Questo progetto non è affiliato né approvato da loro.

## Tag

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **Unisciti al canale per gli aggiornamenti:** @Priv8_VD https://t.me/Priv8_VD
