<p align="center">
  <img src="src/paralab-icon.svg" width="96" height="96" alt="ParaLab flask logo">
</p>

# ParaLab

ParaLab is a browser-based ROM and save editor for **Tamagotchi Paradise** and **My Lab**. It processes ROMs, saves, and device keys locally in your browser.

[Open ParaLab](https://x43x61x69.github.io/ParaLab/) · [Guide](https://x43x61x69.github.io/ParaLab/#guide-demos) · [Change Log](https://x43x61x69.github.io/ParaLab/#changelog) · [Report an issue](https://github.com/x43x61x69/ParaLab/issues)

## Quick start

1. Choose **Open ROM** in ParaLab and select a dump from your own device. To back up a connected device, use **Device Console → Read ROM**.
2. Edit in **Workspace**, then choose **Save As** to export a new ROM.
3. Before writing to a device, back up its ROM and saves, check the UART wiring, and keep the device powered throughout the write.

For an offline copy, run `node build.js` with Node.js in the repository root and open `dist/ParaLab.html`.

## What you can do

| Tool | Common tasks |
| --- | --- |
| **Workspace** | Edit characters, sprites, names, Lab Items, and on-device menus. Translate supported ROMs to Traditional Chinese. |
| **Save Editor** | Open, edit, and back up saves. |
| **Device Console** | Read and write ROMs or saves over USB–UART, launch Playdates, and send gifts or Lab Items. |
| **My Lab** | Prepare a stock microSD update or open **Experimental → Porting** to adapt supported My Lab firmware for Paradise hardware. |
| **Lab & Shop Codes** | Search Paradise Lab Sticker Codes and Shop Codes. |

To connect two devices over the internet, open [Remote Connection](https://x43x61x69.github.io/ParaLab/#remote-connection).

<a id="paralab-link"></a>

## ParaLink

The companion USB–UART bridge supports the H717 and K191 models. Open **ParaLink** in the web app for wiring and updates. [ParaLink source and build instructions](https://github.com/x43x61x69/ParaLab-Link)

## Credits and licenses

| Contribution | Attribution |
| --- | --- |
| ROM workspace, on-device menu, and Flash Tool | [Paramix Studio by mameise](https://github.com/mameise/Paramix-Studio) and its contributors |
| Traditional Chinese ROM conversion | [tamagotchi-paradise-zh-patcher by sawaYch](https://github.com/sawaYch/tamagotchi-paradise-zh-patcher) and [x43x61x69’s My Lab fork](https://github.com/x43x61x69/tamagotchi-paradise-zh-patcher) |
| Translation dictionaries and glyphs | OpenCC dictionaries, Cubic 11, and Fusion Pixel. See the [included license notices](src/translation/). |

ParaLab is maintained by **x43x61x69** and licensed under [GPL-3.0-or-later](LICENSE). The settings code also carries an [MIT notice](licenses/paradise-zh-patcher-MIT.txt).

ParaLab is an unofficial fan project intended for personal, non-commercial use. The GPL permits commercial use of the covered code. Rights to third-party trademarks, artwork, characters, and game ROMs remain with their respective owners. Bring your own ROMs, saves, and device keys. Tamagotchi is a trademark of Bandai and its affiliates.
