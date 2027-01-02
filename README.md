# Packages for jornada6xx-linux

English | [Українська](README.uk.md)

Programs for [Linux on the HP Jornada 680 and 690](https://github.com/aisaiev/jornada6xx-linux),
installed with `opkg`.

`opkg` is in jornada6xx-linux from v2.0 on.

| Package | What it is |
|---|---|
| `doom` | Doom on the whole 640x240 screen, with sound effects, about 20 frames per second on the 690. Needs your own `doom1.wad` (shareware), `doom.wad` or `doom2.wad` in `games/doom` on the CF card |
| `wolf3d` | Wolfenstein 3D on the whole screen, with sound effects and music, 20 to 25 frames per second on the 690 and the 680. Needs your own [data of the game](#wolf3d) on the CF card |
| `retrogames` | games of the Nintendo (NES), Game Boy and Game Boy Color, with sound and saved games: the Game Boy shows nearly all of its 60 frames per second, the NES about 20 to 25, on the 690 and the 680. Needs your own [games](#retrogames) on the CF card |
| `links` | web browser with https: `links` for text, `links -g` with pictures and proportional fonts, both with the touchscreen. No JavaScript |
| `ca-certificates` | root certificates of Mozilla, comes with `links` |
| `tmux` | several windows and panes in one terminal; what runs in them outlives a lost SSH connection |
| `picocom` | terminal for the serial port: the Jornada as the console of a router or a board |
| `radio` | [internet radio player](#radio), already in the system |
| `wavplay` | plays WAV files, already in the system |
| `jornada-tools` | [`jornada-config`](#jornada-config) and the other small commands, console fonts and keys, already in the system |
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

## doom

![The title of Doom](images/doom.png)

Copy `doom1.wad` (shareware), `doom.wad` or `doom2.wad` to `games/doom` on the CF card and start `doom`.

- The arrows walk, Ctrl shoots, Space opens doors, Shift runs, Alt with the arrows steps aside, `1` to `7` choose the weapon, Tab shows the map.
- Esc opens the menu, F2 saves, F3 loads, F4 is for the volume, F10 quits. Saved games are in `games/doom/savegame`.
- There are sound effects, but no music. `doom -nosound` is without them and a little faster, `doom -narrow` keeps the shape of the original picture.
- It works on the Jornada itself, not over SSH.

## wolf3d

![The title of Wolfenstein 3D](images/wolf3d.png)

Copy the eight data files of the game to `games/wolf3d` on the CF card and start `wolf3d`:
`VSWAP`, `VGAGRAPH`, `VGAHEAD`, `VGADICT`, `GAMEMAPS`, `MAPHEAD`, `AUDIOT` and `AUDIOHED`, all with `.WL6` (full
version 1.4 or 1.1) or `.WL1` (shareware 1.4). `wolf3d` sees by itself which version it is.

- The arrows walk, Ctrl shoots, Space opens doors, Shift runs, Alt with the arrows steps aside, `1` to `4` choose the weapon.
- Esc opens the menu, F2 saves, F3 loads, F4 is for the sound and the music. Saved games are in `games/wolf3d` too.
- It works on the Jornada itself, not over SSH.

## retrogames

![The shelf of games with their covers](images/retrogames.png)

Copy the games to the CF card, `*.nes` to `games/roms/nes`, `*.gb` and `*.gbc` to `games/roms/gb`, as they are or each in
a `*.zip`. `retrogames` shows a shelf with their covers, `retrogames NAME` starts one at once.

- The arrows walk, `X` is A, `Z` is B, Enter is Start, Space is Select. Esc goes back to the shelf.
- F2 saves the game at any moment, F3 loads it, `P` is for a pause. The saved games are next to the game on the card.
- `W` makes the picture wide or narrow, `-` and `=` change the contrast for the games only.
- On the shelf the arrows choose, Tab goes to the other console, Enter plays, `H` shows all the keys. The stylus works there
  too, when it is switched on in `jornada-config`.
- The covers come from [thumbnails.libretro.com](https://thumbnails.libretro.com) when there is a network, and stay in
  `games/roms/covers` on the card. They are found by the whole name of the file, like `Tetris (Europe).nes`. Only this name
  is sent. Your own picture goes next to the game, as `NAME.png`; `COVERS=0` in `games/roms/retrogames.cfg` switches the network off.
- `C` changes the colors of the games for the black and white Game Boy: gray, green, olive, color, brown, blue, pastel.
- It works on the Jornada itself, not over SSH.

## links

<p align="center">
  <img src="images/links.png" width="49%" alt="links with the first web page">
  <img src="images/links-g.png" width="49%" alt="links -g with a page of Wikipedia">
</p>

`links uk.wikipedia.org` or `links -g uk.wikipedia.org`. The graphical mode works on the Jornada itself, not over SSH.

- `g` asks for an address, `z` goes back, Space and `b` turn the pages, Esc opens the menu, `q` leaves.
- To follow links with the stylus, switch it on in `jornada-config`: System Options → Touchscreen.
- `s` opens the bookmarks. They are in `bookmarks.html` on the card, and `links` without an address starts with them.
- https needs the right date: set it in `jornada-config` → Time.
- A simple page needs 3–5 MB of memory, one with photos 7 MB and more. A page too big for the memory closes `links`
  with "out of memory". On the 680 (16 MB) use `links` for such pages, and `links -g` for simple ones; very long
  articles may not open there at all.

## tmux

![tmux with three panes](images/tmux.png)

`tmux` starts it, `tmux attach` comes back to what was left running, over SSH or on the Jornada itself.
The commands are Ctrl+B and then a key:

- `c` a new window, `0`…`9` go to a window, `n` the next one;
- `%` splits the screen side by side, `"` one above the other, the arrows go between the panes, `x` closes one;
- `d` leaves, and everything keeps running; `[` scrolls back, `q` ends that.

The first start takes about 7 seconds, the memory is about 1 MB. A window remembers 500 lines; this and the other settings
are in `/etc/tmux.conf`. `links -g`, `doom`, `wolf3d`, `retrogames` and the stylus do not work inside tmux: use another console for them.

## picocom

![picocom with its list of commands](images/picocom.png)

First free the serial port, it has a command line of the system on it: `jornada-config` → System Options → Serial port →
Free for other programs, then `reboot`. After that

```
picocom -b 115200 /dev/ttySC1
```

- The commands are Ctrl+A and then Ctrl+X to leave, Ctrl+U and Ctrl+D for a higher and a lower speed, Ctrl+H for help.
- `-g /mnt/cf/log.txt` also writes everything to a file on the card.
- The connector is RS-232 with its voltages: a board with 3.3 V pins needs an adapter between them.
- The HP cable is made for a PC and goes straight into one. A router comes with a cable for a PC as well: between two
  such cables put a null modem adapter.
- The screen scrolls slower than 115200 baud delivers. Tens of KB at once are fine, of a longer stream a part gets lost.
  Start `picocom` in `tmux` for that, or use 38400.

## radio

![radio playing a station](images/radio.png)

`radio` plays MP3 stations from the internet. It finds them by country, by genre or by name in the
[Radio Browser](https://www.radio-browser.info) directory.

- The arrows choose, Enter opens a list or plays, Esc goes between the playlist and the sources.
- Space stops, `+` and `-` change the volume, `/` searches, `f` adds the station to your own, `q` quits.
- Your own stations are in `radio.txt` on the card. All of it is in the [full description](https://github.com/aisaiev/jornada6xx-linux/blob/main/docs/usage.md#internet-radio).

## jornada-config

![The menu of jornada-config](images/jornada-config.png)

`jornada-config` from the package `jornada-tools` is for the settings of the system: the network and Wi-Fi, the screen, the volume, autostart,
the serial port, the touchscreen, the clock and updates of the programs. The same package has `screenshot`: it saves a picture of the screen on the card,
since [v2.3](https://github.com/aisaiev/jornada6xx-linux/releases/tag/v2.3) also on Fn + Backspace.

- It opens with the top icon beside the screen too. The arrows choose, Enter opens, Tab goes to the buttons, Esc goes back.
- The settings are kept in `jornada.cfg` on the card. More in the [full description](https://github.com/aisaiev/jornada6xx-linux/blob/main/docs/usage.md#settings).

## Without a network

Copy an `.ipk` file from [sh3](sh3) to the card and give its name,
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
- `sources/`: the source code of `doom`, `wolf3d`, `retrogames`, `links` and `picocom`, the changes and the build scripts, also for `tmux`
  (with libevent in it), whose sources its script downloads and checks. `links` also contains LibreSSL,
  libpng, libjpeg, zlib and the client part of gpm; its script downloads the first three and has their checksums, the others come from jornada6xx-linux
- `radio`, `wavplay`, `jornada-tools` and `opkg` are built by [jornada6xx-linux](https://github.com/aisaiev/jornada6xx-linux):
  its folders [ipk](https://github.com/aisaiev/jornada6xx-linux/tree/main/ipk) and [src](https://github.com/aisaiev/jornada6xx-linux/tree/main/src). `jornada-tools` 1.0-2 and `opkg` 0.10.0-2
  are those of [v2.0](https://github.com/aisaiev/jornada6xx-linux/tree/v2.0), `radio` 1.0-2 is that of [v2.1](https://github.com/aisaiev/jornada6xx-linux/tree/v2.1), `jornada-tools` 1.0-3 that of [v2.2](https://github.com/aisaiev/jornada6xx-linux/tree/v2.2) and 1.0-5 that of [v2.3](https://github.com/aisaiev/jornada6xx-linux/tree/v2.3), version 1.0-1 (`opkg` 0.10.0-1) is commit [70c1920](https://github.com/aisaiev/jornada6xx-linux/tree/70c1920). The addresses and checksums of the libraries' sources
  are in [scripts/versions.sh](https://github.com/aisaiev/jornada6xx-linux/blob/v2.0/scripts/versions.sh)
- `images/`: pictures of the screen, taken on the 680 and the 690. The page in the picture of `links -g` is [Tux](https://en.wikipedia.org/wiki/Tux_(mascot))
  from Wikipedia, CC BY-SA 4.0, with the penguin of Larry Ewing, made with GIMP
- `tools/`: `mkipk.sh` makes a package, `mkindex.sh` the signed list

Each package has its own license, see the `License` field (`opkg info doom`) and the text in `/usr/share/licenses` after installing.
The scripts in `tools` are under GPL-2.0-only, as jornada6xx-linux is.

## Trademarks and pictures

This is a hobby project. It is not affiliated with or endorsed by HP, Nintendo, id Software, Konami, Bandai Namco or any other
company named here. The names of the devices and the games are trademarks of their owners and only say what the programs work with.

The artwork of the games in the pictures of the screen belongs to its owners and is there to show how the programs look.
