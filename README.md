# Chromatic Orbit

Chromatic Orbit is independent firmware for the ModRetro Chromatic. It adds an in-game settings menu and a cartridge SDK for capability discovery, Wi-Fi status, and passive Bluetooth LE scanning. The ESP32 handles the menu and radio features. The FPGA runs Game Boy and Game Boy Color cartridges and provides the mailbox for Orbit-aware cartridges.

This is an initial source release based on ModRetro MCU v4.6 and FPGA v18.14. Orbit is an independent project with no ModRetro affiliation.

## Build

Run the firmware commands from the repository root. Each run checks out the pinned upstream sources, applies the Orbit patches, and writes its results under `build/`. Both scripts accept `--prepare-only` to verify the source and patches without a compiler.

### ESP32 firmware

Install and activate [ESP-IDF v5.3.4](https://docs.espressif.com/projects/esp-idf/en/v5.3.4/esp32/get-started/index.html) with its ESP32 toolchain. The script requires [the exact v5.3.4 commit](https://github.com/espressif/esp-idf/tree/1b459d9c4950395dec12ce19256c73f9a41e306f).

```sh
./scripts/build-mcu.sh --persistent-wifi --cart-demo
```

The `--cart-demo` option enables persistent Wi-Fi, Render Lab, and the Orbit cartridge demo. Run without `--cart-demo` for the menu and persistent Wi-Fi alone. Add `--render-lab` to that build for the serial-triggered graphics benchmark. See [Wi-Fi setup](firmware/mcu/WIFI.md) and [Render Lab](firmware/mcu/RENDER-LAB.md).

The script prints the directory containing `chromatic-orbit-mcu.bin`, the bootloader, the partition table, the build configuration, and checksums.

### FPGA firmware

Install Gowin FPGA Designer and make a licensed `gw_sh` available on `PATH`. The script also checks the standard macOS GowinIDE location. Set `CHROMATIC_ORBIT_GOWIN_ROOT` for a different macOS installation.

```sh
./scripts/build-fpga.sh
```

The build targets the upstream GW5A-EV25UG256CC1/I0 revision A project. It exports `chromatic-orbit-fpga.fs` and the timing report after checking for zero setup and hold violations. See the [reference FPGA checksum](firmware/fpga/known-good.sha256) for the previously tested image.

The source pins and optional local cache settings are in [the build scripts](scripts/). Set `CHROMATIC_ORBIT_BUILD_ROOT` to use a build directory outside the checkout.

### Example cartridge

The [Orbit launcher](examples/orbit-launcher/) is a small companion example. Build it with GBDK-2020, then use it with the MCU demo profile and compatible FPGA mailbox firmware to launch Dusk Run or Signal Dawn.

## Handheld observations

On the earlier installed Orbit baseline, Dusk Run launched from the Codex cartridge and completed 480 frame transfers over eight seconds. The sampled Wi-Fi status stayed connected, and all 43 network probes during the run received replies. A separate BLE scan showed 47 nearby devices. On the same installed baseline, Pokémon Yellow booted, loaded the existing save, and responded to the D-pad.

The frame count comes from ESP32-to-FPGA transfer telemetry on that installed baseline.

## Source verification

The ESP32 demo profile built with ESP-IDF v5.3.4. The launcher compiled with GBDK-2020 4.5.0, passed its host mailbox tests, and booted in Game Boy and Game Boy Color emulation. FPGA source preparation and Gowin synthesis passed. The Gowin V1.9.12.04-1 run on macOS stalled during placement, so place-and-route and timing for this source release remain unverified.

## Sunwarden

Sunwarden has a standalone browser build and a local multiplayer setup. Its handheld Expedition mode requires the separate Sunwarden firmware integration. [Sunwarden game source](https://github.com/theChristopher16/sunwarden)

## License and credits

Orbit builds on ModRetro's open-source firmware, the Gameboy_MiSTer core, and the Chromatic Home mailbox and radio work. See [NOTICE.md](NOTICE.md) for pinned sources, attribution, and component licenses, and [COPYING](COPYING) for the GPL text.
