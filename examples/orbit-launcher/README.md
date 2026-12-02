# Orbit launcher

This example cartridge opens a firmware-rendered scene through the Chromatic Orbit mailbox. On a Game Boy Color with the Orbit demo firmware, select **Dusk Run** or **Signal Dawn** with the D-pad and launch with **A** or **Start**. **B** cancels a pending launch. On a Game Boy it shows **GAME BOY MODE**. On a Game Boy Color without the bridge it shows **NO ORBIT BRIDGE**.

## Build and check

From the repository root, with [GBDK-2020](https://github.com/gbdk-2020/gbdk-2020/releases/tag/4.5.0) and a host C compiler installed, run the following commands.

```sh
make -C examples/orbit-launcher LCC=/path/to/gbdk/bin/lcc
make -C examples/orbit-launcher check
```

The build writes `build/orbit-live-cart/chromatic-orbit-demo.gbc`, a 32 KiB MBC5 cartridge without SRAM. The host check covers descriptor encoding, mailbox rejection, stale replies, timeout, and cancellation.

## Mailbox protocol

The seven-byte descriptor contains magic bytes `4F 52`, format version 1, a nonzero little-endian 16-bit seed, a palette index, and CRC-8. The CRC uses polynomial `0x07`, initial value zero, no reflection, and no final XOR. Dusk Run uses seed `0x165B` and palette 0. Signal Dawn uses seed `0xA7C3` and palette 2.

The launcher probes capability bit 2 with command `0x04`. To launch, it sends `0x60` to begin, `0x70 | nibble` for each low-then-high nibble, `0x61` to commit, and `0x62` to launch. Each transfer waits for a busy transition on `FF65` followed by `CH_OK` on `FF63`. Commands time out after 180 display frames. Cancellation clears the pending mailbox command.
