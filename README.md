# TWRP 12.1 Device Tree for Sony Xperia 5 II (`pdx206` / `XQ-AS72`)

Stock kernel & stock ROM (`/data` FBEv1) compatible TWRP 12.1 device tree.

## Supported Device & Firmware

- **Device**: Sony Xperia 5 II (`pdx206` / `XQ-AS72`)
- **Stock Firmware**: `58.2.A.10.126` (Android 12, kernel `4.19.157-perf+`, `EDO-2.2.0-221003-1451`)
- **Encryption**: Pure FBEv1 (`/data` on `sda90`, `fileencryption=ice,wrappedkey`, `PRODUCT_SHIPPING_API_LEVEL := 29`, `TW_USE_FSCRYPT_POLICY := 1`, `TW_PREPARE_DATA_MEDIA_EARLY := true`)

## Working Features

- ADB & MTP
- `/data` decryption on stock Android 12 (FBEv1, no Format Data required)
- Touch screen (stock `sec_touchscreen.ko` + aftermarket LCD wake fix)
- Stock vendor kernel modules (`sec_touchscreen.ko`, `last_logs.ko`, `lcd.ko`, `texfat.ko`, `et580-int.ko`, `flash_led.ko`)
- Brightness control & vibration (`vendor.qti.hardware.vibrator.service`)
- Backup / Restore & ZIP / Image flashing

## Build Instructions

### Local Build

```bash
repo init --depth=1 -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp -b twrp-12.1
repo sync -c --no-clone-bundle --no-tags --optimized-fetch --prune --force-sync -j$(nproc --all)
git clone https://github.com/unfly93/twrp_sony_pdx206 -b stock-twrp device/sony/pdx206

export ALLOW_MISSING_DEPENDENCIES=true
source build/envsetup.sh
lunch twrp_pdx206-eng
mka recoveryimage
```

### GitHub Actions

Automated builds are configured in `.github/workflows/build_twrp.yml` (`workflow_dispatch`).

## Flash Instructions

```bash
fastboot flash recovery twrp-12.1-pdx206-stock-1.0.0.img
```

> Only flash the `recovery` partition. Do NOT modify `boot` or `dtbo`.
