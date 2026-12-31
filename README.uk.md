# Пакети для jornada6xx-linux

[English](README.md) | Українська

Програми для [Linux на HP Jornada 680 і 690](https://github.com/aisaiev/jornada6xx-linux), які
встановлюються через `opkg`.

`opkg` є в jornada6xx-linux, починаючи з v2.0.

| Пакет | Що це |
|---|---|
| `doom` | Doom на весь екран 640x240, зі звуковими ефектами, близько 20 кадрів за секунду на 690. Потрібен ваш власний `doom1.wad` (shareware), `doom.wad` або `doom2.wad` у папці `games/doom` на CF-картці |
| `radio` | інтернет-радіо, вже є в системі |
| `wavplay` | програє файли WAV, вже є в системі |
| `jornada-tools` | `jornada-config` та інші дрібні команди, шрифти й розкладка консолі, вже є в системі |
| `opkg` | сам менеджер пакетів, вже є в системі |

## Як користуватися

```
opkg update            отримати список пакетів
opkg list              що є
opkg install doom      встановити
opkg upgrade           оновити все встановлене
opkg remove doom       видалити
opkg restore           знову встановити те, що пам'ятає картка, після заміни rootfs.img
```

Без мережі: скопіюйте файл `.ipk` з папки [sh3](sh3) на картку і вкажіть його,
`opkg install /mnt/cf/packages/doom_*.ipk`.

У `/etc/opkg/opkg.conf` потрібен рядок

```
src/gz main https://raw.githubusercontent.com/aisaiev/jornada6xx-packages/main/sh3
```

Список пакетів підписаний і містить SHA-256 кожного пакета. `opkg` не приймає списку, який не
підписано ключем із `/etc/opkg/keys`. Ключ цього репозиторію: [jornada6xx.pub](jornada6xx.pub).

## Що тут є

- `sh3/`: пакети й підписаний список
- `sources/`: вихідний код `doom`, зміни та скрипт збірки
- `radio`, `wavplay`, `jornada-tools` і `opkg` збирає [jornada6xx-linux](https://github.com/aisaiev/jornada6xx-linux):
  папки [ipk](https://github.com/aisaiev/jornada6xx-linux/tree/main/ipk) і [src](https://github.com/aisaiev/jornada6xx-linux/tree/main/src). `jornada-tools` 1.0-2 і `opkg` 0.10.0-2
  — з [v2.0](https://github.com/aisaiev/jornada6xx-linux/tree/v2.0), версія 1.0-1 (`opkg` 0.10.0-1) — коміт [70c1920](https://github.com/aisaiev/jornada6xx-linux/tree/70c1920). Адреси й контрольні суми вихідних кодів бібліотек —
  у [scripts/versions.sh](https://github.com/aisaiev/jornada6xx-linux/blob/v2.0/scripts/versions.sh)
- `tools/`: `mkipk.sh` робить пакет, `mkindex.sh` підписаний список

Кожен пакет має власну ліцензію, дивіться поле `License` (`opkg info doom`) і текст у `/usr/share/licenses` після встановлення.
Скрипти в `tools` мають ліцензію GPL-2.0-only, як і jornada6xx-linux.
