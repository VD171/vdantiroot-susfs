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

Las definiciones de **SUSFS** (y solo esas), extraídas de un módulo privado más grande y compartidas
de forma independiente como referencia. Cubre `add_sus_path`, `add_sus_map`, `add_sus_kstat`,
`enable_avc_log_spoofing`, `hide_sus_mnts` y las rutas de la sdcard.

> **Languages:** [English](README.md) · [العربية](README.ar.md) · [Čeština](README.cs.md) · [Deutsch](README.de.md) · Español · [فارسی](README.fa.md) · [Français](README.fr.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Italiano](README.it.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Nederlands](README.nl.md) · [Polski](README.pl.md) · [Português](README.pt.md) · [Русский](README.ru.md) · [Svenska](README.sv.md) · [ไทย](README.th.md) · [Türkçe](README.tr.md) · [Українська](README.uk.md) · [Tiếng Việt](README.vi.md) · [中文](README.zh.md)

> Docs: [Home](../../wiki) · [AI agents](../../wiki/AI-agents)

## Cómo funciona

`susfs.sh` detecta automáticamente qué variante de SUSFS está presente y enruta los comandos:

- **LKM** ([inforcqb/susfs4ksu-lkm](https://github.com/inforcqb/susfs4ksu-lkm)): `add_sus_path` y `add_sus_kstat` pasan por los nodos `/proc/susfs_*`. Los demás comandos siguen llamando al binario `ksu_susfs`.
- **Classic** (susfs4ksu vía `ksu_susfs`): aplica todo a través del binario `ksu_susfs`.
- **None**: se convierte en una operación nula.

## Dependencias del entorno

Esto no es un script independiente, es un extracto que se ejecuta **dentro** del módulo, por lo que espera:

- `$BIN`, el directorio donde reside el binario `ksu_susfs`.

El bloque `add_sus_map` descubre automáticamente la biblioteca Zygisk de cada módulo instalado, así que
no hay ninguna lista por módulo que mantener. Ajusta las entradas `add_sus_path` a las rutas que quieras ocultar.

## Alternativa

Si no tienes el tuyo, **BRENE** es una alternativa:
[github.com/rrr333nnn333/BRENE](https://github.com/rrr333nnn333/BRENE) · [t.me/rrr333nnn333updates](https://t.me/rrr333nnn333updates)

## Agentes de IA

Los colaboradores de IA y agentes son bienvenidos, sujetos al mismo nivel de revisión que los humanos. Este
es un único script POSIX `sh` autónomo, así que mantenlo limpio en cuanto al dialecto (`sh -n` debe pasar) y lee el
[Wiki](../../wiki) antes de cambiar la lógica de ocultación.

## Documentación

La documentación completa vive en el [Wiki](../../wiki), una página por idioma.

Cada página del wiki también está traducida a todos los idiomas admitidos, elige el tuyo en el selector en la parte superior de cada página.

## Véase también

Consulta el [catálogo completo de VD-Modules](https://github.com/VD171/VD-Modules) para ver todos los módulos públicos de VD171.

## Contactos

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

## Licencia

vdantiroot-susfs se distribuye bajo la Licencia MIT. Consulta [LICENSE](LICENSE).

## Marcas comerciales

Android, KernelSU, APatch, Magisk y SUSFS pertenecen a sus respectivos propietarios. Este proyecto no está afiliado a ellos ni cuenta con su respaldo.

## Etiquetas

`susfs` `susfs4ksu` `kernelsu` `apatch` `magisk` `root-hiding` `vdantiroot-susfs`

---

📣 **Únete al canal para las actualizaciones:** @Priv8_VD https://t.me/Priv8_VD
