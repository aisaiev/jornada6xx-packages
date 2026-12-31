# Пакети для jornada6xx-linux

In English: [README.md](README.md)

Програми для [Linux на HP Jornada 680 і 690](https://github.com/aisaiev/jornada6xx-linux), які
встановлюються через `opkg`.

**У jornada6xx-linux v1.4 `opkg` ще немає, він з'явиться в наступному релізі.**

| Пакет | Що це |
|---|---|
| `doom` | Doom на весь екран 640x240, зі звуковими ефектами, близько 20 кадрів за секунду на 690. Потрібен ваш власний `doom1.wad` (shareware), `doom.wad` або `doom2.wad` у папці `games/doom` на CF-картці |

## Як користуватися

```
opkg update            отримати список пакетів
opkg list              що є
opkg install doom      встановити
opkg upgrade           оновити все встановлене
opkg remove doom       видалити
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
- `sources/`: для кожного пакета його вихідний код, зміни та скрипт збірки
- `tools/`: `mkipk.sh` робить пакет, `mkindex.sh` підписаний список

Кожен пакет має власну ліцензію, дивіться поле `License` (`opkg info doom`) і його папку в `sources`.
Скрипти в `tools` мають ліцензію GPL-2.0-only, як і jornada6xx-linux.
