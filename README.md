# Packages for jornada6xx-linux

Українською: [README.uk.md](README.uk.md)

Programs for [Linux on the HP Jornada 680 and 690](https://github.com/aisaiev/jornada6xx-linux),
installed with `opkg`.

**`opkg` is not in jornada6xx-linux v1.4, it comes with the next release.**

| Package | What it is |
|---|---|
| `doom` | Doom on the whole 640x240 screen, with sound effects, about 20 frames per second on the 690. Needs your own `doom1.wad` (shareware), `doom.wad` or `doom2.wad` in `games/doom` on the CF card |

## Using it

```
opkg update            get the list of packages
opkg list              what there is
opkg install doom      install
opkg upgrade           bring everything installed up to date
opkg remove doom       remove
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
- `sources/`: for every package its source code, the changes and the build script
- `tools/`: `mkipk.sh` makes a package, `mkindex.sh` the signed list

Each package has its own license, see the `License` field (`opkg info doom`) and its folder in `sources`.
The scripts in `tools` are under GPL-2.0-only, as jornada6xx-linux is.
