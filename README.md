# Packages for jornada6xx-linux

English | [Українська](README.uk.md)

Programs for [Linux on the HP Jornada 680 and 690](https://github.com/aisaiev/jornada6xx-linux),
installed with `opkg`.

`opkg` is in jornada6xx-linux from v2.0 on.

| Package | What it is |
|---|---|
| `doom` | Doom on the whole 640x240 screen, with sound effects, about 20 frames per second on the 690. Needs your own `doom1.wad` (shareware), `doom.wad` or `doom2.wad` in `games/doom` on the CF card |
| `radio` | internet radio player, already in the system |
| `wavplay` | plays WAV files, already in the system |
| `jornada-tools` | `jornada-config` and the other small commands, console fonts and keys, already in the system |
| `opkg` | the package manager itself, already in the system |

## Using it

```
opkg update            get the list of packages
opkg list              what there is
opkg install doom      install
opkg upgrade           bring everything installed up to date
opkg remove doom       remove
opkg restore           install again what the card remembers, after a new rootfs.img
```

Without a network: copy an `.ipk` file from [sh3](sh3) to the card and give its name,
`opkg install /mnt/cf/packages/doom_*.ipk`.

`/etc/opkg/opkg.conf` needs the line

```
src/gz main https://raw.githubusercontent.com/aisaiev/jornada6xx-packages/main/sh3
```

The list of packages is signed, and it holds the SHA-256 of every package. `opkg` refuses a list
that is not signed with a key from `/etc/opkg/keys`. The key of this repository is
[jornada6xx.pub](jornada6xx.pub).

## What is here

- `sh3/`: the packages and the signed list
- `sources/`: the source code of `doom`, the changes and the build script
- `radio`, `wavplay`, `jornada-tools` and `opkg` are built by [jornada6xx-linux](https://github.com/aisaiev/jornada6xx-linux):
  its folders [ipk](https://github.com/aisaiev/jornada6xx-linux/tree/main/ipk) and [src](https://github.com/aisaiev/jornada6xx-linux/tree/main/src). `jornada-tools` 1.0-2 and `opkg` 0.10.0-2
  are those of [v2.0](https://github.com/aisaiev/jornada6xx-linux/tree/v2.0), version 1.0-1 (`opkg` 0.10.0-1) is commit [70c1920](https://github.com/aisaiev/jornada6xx-linux/tree/70c1920). The addresses and checksums of the libraries' sources
  are in [scripts/versions.sh](https://github.com/aisaiev/jornada6xx-linux/blob/v2.0/scripts/versions.sh)
- `tools/`: `mkipk.sh` makes a package, `mkindex.sh` the signed list

Each package has its own license, see the `License` field (`opkg info doom`) and the text in `/usr/share/licenses` after installing.
The scripts in `tools` are under GPL-2.0-only, as jornada6xx-linux is.
