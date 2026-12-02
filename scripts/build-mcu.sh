#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd -- "$(dirname -- "$0")/.." && pwd)
source "$repo_root/scripts/vendor-pins.sh"

prepare_only=false
persistent_wifi=false
render_lab=false
cart_demo=false
for arg in "$@"; do
    case "$arg" in
        --prepare-only) prepare_only=true ;;
        --persistent-wifi) persistent_wifi=true ;;
        --render-lab) render_lab=true ;;
        --cart-demo) cart_demo=true; persistent_wifi=true; render_lab=true ;;
        --help)
            printf 'Usage: %s [--prepare-only] [--persistent-wifi] [--render-lab] [--cart-demo]\n' "$0"
            exit 0 ;;
        *)
            printf 'Unknown MCU build option %s.\n' "$arg" >&2
            exit 2 ;;
    esac
done

if ! $prepare_only; then
    if [[ -z ${IDF_PATH:-} ]] || ! command -v idf.py >/dev/null ||
        [[ $(git -C "$IDF_PATH" rev-parse HEAD) != "$IDF_REV" ]]; then
        printf 'Activate ESP-IDF v5.3.4 at %s before building.\n' "$IDF_REV" >&2
        exit 1
    fi
    if ! git -C "$IDF_PATH" diff --quiet HEAD --; then
        printf 'ESP-IDF has modified tracked files. Use the pinned SDK checkout.\n' >&2
        exit 1
    fi
fi

build_root=${CHROMATIC_ORBIT_BUILD_ROOT:-"$repo_root/build"}
mkdir -p "$build_root/mcu"
build_root=$(cd -- "$build_root" && pwd)
profile=firmware
if $persistent_wifi; then profile=persistent-wifi; fi
if $render_lab; then profile="$profile-render-lab"; fi
if $cart_demo; then profile="$profile-cart-demo"; fi
work=$(mktemp -d "$build_root/mcu/$profile.XXXXXXXX")
tree="$work/source"
checkout_vendor "$tree" "$MCU_URL" "$MCU_REV" "${CHROMATIC_ORBIT_MCU_CACHE:-}"

patch_dir="$repo_root/firmware/mcu"
apply_overlay "$tree" "$patch_dir/modretro-v4.6-hardware-sdk.patch"
if $persistent_wifi; then apply_overlay "$tree" "$patch_dir/persistent-wifi.patch"; fi
apply_overlay "$tree" "$patch_dir/menu-theme.patch"
apply_overlay "$tree" "$patch_dir/striped-art.patch"
apply_overlay "$tree" "$patch_dir/menu-structure.patch"
apply_overlay "$tree" "$patch_dir/orbit-theme.patch"
apply_overlay "$tree" "$patch_dir/orbit-system.patch"
apply_overlay "$tree" "$patch_dir/orbit-colors.patch"
apply_overlay "$tree" "$patch_dir/orbit-focus.patch"
if $render_lab; then
    apply_overlay "$tree" "$patch_dir/render-lab.patch"
    apply_overlay "$tree" "$patch_dir/orbit-render.patch"
fi
if $cart_demo; then
    apply_overlay "$tree" "$patch_dir/cart-menu-pulse.patch"
    apply_overlay "$tree" "$patch_dir/cart-demo-render.patch"
    apply_overlay "$tree" "$patch_dir/cart-demo-radio.patch"
fi
cp "$patch_dir/sdkconfig.home" "$tree/sdkconfig.home"
printf 'Prepared MCU source: %s\n' "$tree"
if $prepare_only; then exit 0; fi

(
    cd -- "$tree"
    idf.py -D SDKCONFIG=sdkconfig.home \
        -D 'SDKCONFIG_DEFAULTS=sdkconfig.defaults;radio.defaults' build size
) 2>&1 | tee "$work/build.log"

mkdir -p "$work/images"
cp "$tree/build/mcu_fw.bin" "$work/images/chromatic-orbit-mcu.bin"
cp "$tree/build/bootloader/bootloader.bin" "$work/images/"
cp "$tree/build/partition_table/partition-table.bin" "$work/images/"
cp "$tree/sdkconfig.home" "$work/images/"
(
    cd -- "$work/images"
    write_checksums chromatic-orbit-mcu.bin bootloader.bin partition-table.bin sdkconfig.home > SHA256SUMS
)
printf 'MCU images and checksums: %s\n' "$work/images"
