# Пакети для jornada6xx-linux

[English](README.md) | Українська

Програми для [Linux на HP Jornada 680 і 690](https://github.com/aisaiev/jornada6xx-linux), які
встановлюються через `opkg`.

`opkg` є в jornada6xx-linux, починаючи з v2.0.

| Пакет | Що це |
|---|---|
| `doom` | Doom на весь екран 640x240, зі звуковими ефектами, близько 20 кадрів за секунду на 690. Потрібен ваш власний `doom1.wad` (shareware), `doom.wad` або `doom2.wad` у папці `games/doom` на CF-картці |
| `wolf3d` | Wolfenstein 3D на весь екран, зі звуковими ефектами й музикою, 20–25 кадрів за секунду на 690 і 680. Потрібні ваші власні [файли гри](#wolf3d) на CF-картці |
| `retrogames` | ігри для Nintendo (NES, «Денді»), Game Boy і Game Boy Color, зі звуком і збереженнями: Game Boy показує майже всі свої 60 кадрів за секунду, NES — приблизно 20–25, на 690 і 680. Потрібні ваші власні [ігри](#retrogames) на CF-картці |
| `links` | веббраузер з https: `links` — текст, `links -g` — з картинками і звичайними шрифтами, обидва розуміють сенсорний екран. Без JavaScript |
| `ca-certificates` | кореневі сертифікати Mozilla, ставляться разом із `links` |
| `tmux` | кілька вікон і частин екрана в одному терміналі; програми в них не закриваються, коли обривається SSH |
| `picocom` | термінал для послідовного порту: Jornada як консоль роутера чи плати |
| `radio` | [інтернет-радіо](#radio), вже є в системі |
| `wavplay` | програє файли WAV, вже є в системі |
| `jornada-tools` | [`jornada-config`](#jornada-config) та інші дрібні команди, шрифти й розкладка консолі, вже є в системі |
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

## doom

![Заставка Doom](images/doom.png)

Скопіюйте `doom1.wad` (безкоштовна версія), `doom.wad` або `doom2.wad` у папку `games/doom` на CF-картці й запустіть `doom`.

- Стрілки — рух, Ctrl — постріл, пробіл — двері, Shift — бігти, Alt зі стрілками — крок убік, `1`–`7` — зброя, Tab — карта.
- Esc відкриває меню, F2 зберігає, F3 завантажує, F4 — гучність, F10 — вийти. Збереження лежать у `games/doom/savegame`.
- Є звукові ефекти, музики немає. `doom -nosound` — без звуку й трохи швидше, `doom -narrow` зберігає пропорції оригіналу.
- Працює на самій Jornada, не через SSH.

## wolf3d

![Заставка Wolfenstein 3D](images/wolf3d.png)

Скопіюйте вісім файлів гри в папку `games/wolf3d` на CF-картці й запустіть `wolf3d`:
`VSWAP`, `VGAGRAPH`, `VGAHEAD`, `VGADICT`, `GAMEMAPS`, `MAPHEAD`, `AUDIOT` і `AUDIOHED`, усі з розширенням `.WL6` (повна
версія 1.4 або 1.1) чи `.WL1` (безкоштовна 1.4). Яка це версія, `wolf3d` визначає сам.

- Стрілки — рух, Ctrl — постріл, Пробіл — двері, Shift — бігти, Alt зі стрілками — крок убік, `1`–`4` — зброя.
- Esc відкриває меню, F2 зберігає, F3 завантажує, F4 — звук і музика. Збереження теж лежать у `games/wolf3d`.
- Працює на самій Jornada, не через SSH.

## retrogames

![Полиця з іграми та їхніми обкладинками](images/retrogames.png)

Скопіюйте ігри на CF-картку: `*.nes` у `games/roms/nes`, `*.gb` і `*.gbc` у `games/roms/gb`, як є або кожну в
`*.zip`. `retrogames` показує полицю з їхніми обкладинками, `retrogames НАЗВА` одразу запускає гру.

- Стрілки — рух, `X` — кнопка A, `Z` — B, Enter — Start, пробіл — Select. Esc повертає до полиці.
- F2 зберігає гру в будь-яку мить, F3 завантажує, `P` — пауза. Збереження лежать поруч із грою на картці.
- `W` робить картинку ширшою чи вужчою, `-` і `=` міняють контраст лише для ігор.
- На полиці стрілки вибирають гру, Tab — іншу приставку, Enter запускає, `H` показує всі клавіші. Стилус там теж
  працює, якщо його ввімкнено в `jornada-config`.
- Обкладинки завантажуються з [thumbnails.libretro.com](https://thumbnails.libretro.com), коли є мережа, і лишаються в
  `games/roms/covers` на картці. Шукаються вони за повною назвою файлу, як-от `Tetris (Europe).nes`. Надсилається лише ця
  назва. Власну картинку покладіть поруч із грою як `НАЗВА.png`; `COVERS=0` у `games/roms/retrogames.cfg` вимикає мережу.
- `C` міняє кольори в іграх для чорно-білого Game Boy: gray, green, olive, color, brown, blue, pastel.
- Працює на самій Jornada, не через SSH.

## links

<p align="center">
  <img src="images/links.png" width="49%" alt="links з першою вебсторінкою">
  <img src="images/links-g.png" width="49%" alt="links -g зі сторінкою Вікіпедії">
</p>

`links uk.wikipedia.org` або `links -g uk.wikipedia.org`. Графічний режим працює на самій Jornada, не через SSH.

- `g` — ввести адресу, `z` — назад, пробіл і `b` — гортати, Esc — меню, `q` — вийти.
- Щоб переходити за посиланнями стилусом, увімкніть його в `jornada-config`: System Options → Touchscreen.
- `s` — закладки. Вони лежать у `bookmarks.html` на картці, і `links` без адреси відкриває їх.
- Для https потрібна правильна дата: `jornada-config` → Time.
- Проста сторінка займає 3–5 МБ пам'яті, з фотографіями — 7 МБ і більше. Якщо сторінка не вміщається в пам'ять,
  `links` закривається з повідомленням "out of memory". На 680 (16 МБ) відкривайте такі сторінки в `links`, а прості —
  в `links -g`; дуже довгі статті там можуть не відкритися взагалі.

## tmux

![tmux із трьома частинами](images/tmux.png)

`tmux` запускає його, `tmux attach` повертає до того, що лишилося працювати, — через SSH чи на самій Jornada.
Команди — це Ctrl+B, а потім клавіша:

- `c` — нове вікно, `0`…`9` — перейти до вікна, `n` — наступне;
- `%` — поділити екран на ліву й праву частини, `"` — на верхню й нижню, стрілки — перейти між ними, `x` — закрити частину;
- `d` — вийти, а все працюватиме далі; `[` — гортати назад, `q` — закінчити гортання.

Перший запуск триває близько 7 секунд, пам'яті йде близько 1 МБ. Вікно пам'ятає 500 рядків; це та інші налаштування — в
`/etc/tmux.conf`. `links -g`, `doom`, `wolf3d`, `retrogames` і стилус усередині tmux не працюють: для них візьміть іншу консоль.

## picocom

![picocom зі списком команд](images/picocom.png)

Спершу звільніть послідовний порт, бо на ньому командний рядок системи: `jornada-config` → System Options → Serial port →
Free for other programs, потім `reboot`. Після цього

```
picocom -b 115200 /dev/ttySC1
```

- Команди — це Ctrl+A, а потім Ctrl+X — вийти, Ctrl+U і Ctrl+D — більша й менша швидкість, Ctrl+H — довідка.
- `-g /mnt/cf/log.txt` ще й записує все у файл на картці.
- Роз'єм — справжній RS-232 з його напругами: платі з виводами 3,3 В потрібен перехідник.
- Кабель HP зроблено для ПК, до нього він підходить напряму. Кабель роутера теж розрахований на ПК, тож між двома
  такими кабелями потрібен нуль-модемний перехідник.
- Екран гортається повільніше, ніж приходять дані на 115200. Десятки КБ поспіль проходять нормально, а з довшого
  потоку частина губиться. Тоді запускайте `picocom` у `tmux` або беріть швидкість 38400.

## radio

![radio грає станцію](images/radio.png)

`radio` грає MP3-станції з інтернету. Шукає їх за країною, жанром або назвою в каталозі
[Radio Browser](https://www.radio-browser.info).

- Стрілки вибирають, Enter відкриває список або вмикає станцію, Esc перемикає між списком станцій і джерелами.
- Пробіл зупиняє, `+` і `-` міняють гучність, `/` шукає, `f` додає станцію до ваших, `q` — вийти.
- Ваші станції лежать у `radio.txt` на картці. Усе інше — в [повному описі](https://github.com/aisaiev/jornada6xx-linux/blob/main/docs/uk/usage.md#інтернет-радіо).

## jornada-config

![Меню jornada-config](images/jornada-config.png)

`jornada-config` із пакета `jornada-tools` — це налаштування системи: мережа й Wi-Fi, екран, гучність, автозапуск,
послідовний порт, сенсорний екран, годинник і оновлення програм. У цьому ж пакеті є `screenshot`: зберігає знімок екрана на картку,
а з [v2.3](https://github.com/aisaiev/jornada6xx-linux/releases/tag/v2.3) — і на Fn + Backspace.

- Відкривається й верхнім значком біля екрана. Стрілки вибирають, Enter відкриває, Tab переходить до кнопок, Esc — назад.
- Налаштування зберігаються в `jornada.cfg` на картці. Докладніше — в [повному описі](https://github.com/aisaiev/jornada6xx-linux/blob/main/docs/uk/usage.md#налаштування).

## Без мережі

Скопіюйте файл `.ipk` з папки [sh3](sh3) на картку і вкажіть його,
`opkg install /mnt/cf/packages/doom_*.ipk`.

У `/etc/opkg/opkg.conf` потрібен рядок

```
src/gz main https://raw.githubusercontent.com/aisaiev/jornada6xx-packages/main/sh3
```

Список пакетів підписаний і містить SHA-256 кожного пакета. `opkg` не приймає списку, який не
підписано ключем із `/etc/opkg/keys`. Ключ цього репозиторію: [jornada6xx.pub](jornada6xx.pub).

## Що тут є

- `sh3/`: пакети й підписаний список
- `sources/`: вихідний код `doom`, `wolf3d`, `retrogames`, `links` і `picocom`, зміни та скрипти збірки, також для `tmux` (з libevent
  усередині), джерела якого скрипт завантажує і звіряє. У `links` є також LibreSSL, libpng, libjpeg, zlib
  і клієнтська частина gpm; перші три скрипт завантажує і звіряє їхні суми, решта — з jornada6xx-linux
- `radio`, `wavplay`, `jornada-tools` і `opkg` збирає [jornada6xx-linux](https://github.com/aisaiev/jornada6xx-linux):
  папки [ipk](https://github.com/aisaiev/jornada6xx-linux/tree/main/ipk) і [src](https://github.com/aisaiev/jornada6xx-linux/tree/main/src). `jornada-tools` 1.0-2 і `opkg` 0.10.0-2
  — з [v2.0](https://github.com/aisaiev/jornada6xx-linux/tree/v2.0), `radio` 1.0-2 — з [v2.1](https://github.com/aisaiev/jornada6xx-linux/tree/v2.1), `jornada-tools` 1.0-3 — з [v2.2](https://github.com/aisaiev/jornada6xx-linux/tree/v2.2), 1.0-5 — з [v2.3](https://github.com/aisaiev/jornada6xx-linux/tree/v2.3), версія 1.0-1 (`opkg` 0.10.0-1) — коміт [70c1920](https://github.com/aisaiev/jornada6xx-linux/tree/70c1920). Адреси й контрольні суми вихідних кодів бібліотек —
  у [scripts/versions.sh](https://github.com/aisaiev/jornada6xx-linux/blob/v2.0/scripts/versions.sh)
- `images/`: знімки екрана, зроблені на 680 і 690. На знімку `links -g` — сторінка [Tux](https://en.wikipedia.org/wiki/Tux_(mascot))
  з Вікіпедії, CC BY-SA 4.0, пінгвіна намалював Ларрі Юїнг у GIMP
- `tools/`: `mkipk.sh` робить пакет, `mkindex.sh` підписаний список

Кожен пакет має власну ліцензію, дивіться поле `License` (`opkg info doom`) і текст у `/usr/share/licenses` після встановлення.
Скрипти в `tools` мають ліцензію GPL-2.0-only, як і jornada6xx-linux.

## Торгові марки й зображення

Це аматорський проєкт. Він не пов'язаний із HP, Nintendo, id Software, Konami, Bandai Namco чи іншими згаданими тут компаніями,
і вони його не підтримують. Назви пристроїв та ігор — торгові марки їхніх власників, тут вони лише пояснюють, з чим працюють програми.

Малюнки з ігор на знімках екрана належать їхнім власникам і показують, як виглядають програми.
