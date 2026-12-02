# Source and license notices

The Orbit firmware overlays are distributed under the GNU General Public License version 3. Files with their own license notices retain those terms. The Orbit launcher is marked GPL-3.0-or-later. The GPL text is included in [COPYING](COPYING).

- The MCU overlays modify the [ModRetro Chromatic MCU source at v4.6](https://github.com/ModRetro/oss-chromatic-console-mcu/tree/63ed3b62b16768ad2415c9e3b865b438ca40fcc6), published under the [GPL v3](https://github.com/ModRetro/oss-chromatic-console-mcu/blob/63ed3b62b16768ad2415c9e3b865b438ca40fcc6/LICENSE). The striped control illustration in the menu is adapted from ModRetro's [upstream controls asset](https://github.com/ModRetro/oss-chromatic-console-mcu/blob/63ed3b62b16768ad2415c9e3b865b438ca40fcc6/components/images/menu_controls.png).
- The FPGA overlays modify the [ModRetro Chromatic FPGA source at v18.14](https://github.com/ModRetro/oss-chromatic-console-fpga/tree/a01aa375147943cbcd4a41f41585220d55e0c28a), published under the [GPL v3](https://github.com/ModRetro/oss-chromatic-console-fpga/blob/a01aa375147943cbcd4a41f41585220d55e0c28a/LICENSE). The FPGA uses the pinned [Gameboy_MiSTer core](https://github.com/MiSTer-devel/Gameboy_MiSTer/tree/44f43d5797cf6e67480c156b47974d6f1ca9ce4a), with its original source notices.
- The mailbox RTL and MCU radio SDK derive from Chromatic Home. The mailbox RTL retains its GPL-3.0-or-later identifier.
- The MCU build uses [ESP-IDF v5.3.4](https://github.com/espressif/esp-idf/tree/1b459d9c4950395dec12ce19256c73f9a41e306f), including its NimBLE components, and [LVGL 8.4.0](https://github.com/lvgl/lvgl/tree/v8.4.0). Each dependency retains its own license and notices.
- Gowin FPGA Designer and GBDK-2020 are separately obtained build tools.
