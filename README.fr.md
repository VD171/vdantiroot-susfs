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

Les définitions **SUSFS** (et uniquement celles-ci), extraites d'un module privé plus vaste et partagées
de façon autonome à titre de référence. Couvre `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` et les chemins de la sdcard.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · [Español](README.es.md) · [فارسی](README.fa.md) · Français · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## Fonctionnement

`susfs.sh` détecte automatiquement quelle variante de SUSFS est présente et achemine les commandes :

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)) : `add_sus_path` et `add_sus_kstat` passent par les nœuds `/proc/susfs_*`. Les autres commandes appellent toujours le binaire `ksu_susfs`.
- **Classic** (susfs4ksu via `ksu_susfs`) : applique tout via le binaire `ksu_susfs`.
- **None** : devient une opération sans effet.

## Dépendances d'environnement

Ce n'est pas un script autonome, c'est un extrait qui s'exécute **à l'intérieur** du module, il attend donc :

- `$BIN`, le répertoire où se trouve le binaire `ksu_susfs`.

Le bloc `add_sus_map` découvre automatiquement la bibliothèque Zygisk de chaque module installé, il n'y a
donc aucune liste par module à tenir à jour. Ajustez les entrées `add_sus_path` aux chemins que vous voulez masquer.

## Alternative

Si vous n'avez pas le vôtre, **BRENE** est une alternative :
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## Agents d'IA

Les contributeurs IA et agents sont les bienvenus, soumis au même niveau d'examen que les humains. C'est
un unique script POSIX `sh` autonome, gardez-le donc propre sur le plan du dialecte (`sh -n` doit passer) et lisez le
[Wiki](../../wiki) avant de modifier la logique de masquage.

## Documentation

La documentation complète se trouve dans le [Wiki](../../wiki), une page par langue.

Chaque page du wiki est aussi traduite dans toutes les langues prises en charge, choisissez la vôtre dans le sélecteur en haut de chaque page.

## Voir aussi

Consultez le [catalogue complet VD-Modules](https://github.com/VD171/VD-Modules) pour tous les modules publics de VD171.

## Contacts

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

## Licence

vdantiroot-susfs est distribué sous licence MIT. Voir [LICENSE](LICENSE).

## Marques

Android, KernelSU, APatch, Magisk et SUSFS appartiennent à leurs propriétaires respectifs. Ce projet n'est ni affilié à eux ni approuvé par eux.

## Étiquettes

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **Rejoignez le canal pour les mises à jour :** @Priv8_VD https://t.me/Priv8_VD
