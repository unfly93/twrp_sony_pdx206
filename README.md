# OrangeFox 12.1 Device Tree for Sony Xperia 5 II (`pdx206` / `XQ-AS72`)

Stock kernel & stock ROM (`/data` FBEv1) compatible OrangeFox `fox_12.1` device tree.

## Supported Device & Firmware

- **Device**: Sony Xperia 5 II (`pdx206` / `XQ-AS72`)
- **Stock Firmware**: `58.2.A.10.126` (Android 12, kernel `4.19.157-perf+`, `EDO-2.2.0-221003-1451`)
- **Encryption**: Pure FBEv1 (`/data` on `sda90`, `fileencryption=ice,wrappedkey`, `PRODUCT_SHIPPING_API_LEVEL := 29`, `TW_USE_FSCRYPT_POLICY := 1`, `TW_PREPARE_DATA_MEDIA_EARLY := true`, `OF_FIX_DECRYPTION_ON_DATA_MEDIA=1`)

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
git clone --depth=1 https://gitlab.com/OrangeFox/sync.git
cd sync
./orangefox_sync.sh --branch 12.1 --path "${PWD}/../fox_12.1"
cd ../fox_12.1
git clone https://github.com/unfly93/twrp_sony_pdx206 -b stock-orangefox device/sony/pdx206

export ALLOW_MISSING_DEPENDENCIES=true
export LC_ALL="C"
export FOX_BUILD_DEVICE="pdx206"
export FOX_BUILD_TYPE="Unofficial"
export OF_SCREEN_H=2520
export OF_STATUS_H=80
export OF_HIDE_NOTCH=0
export FOX_AB_DEVICE=1
export OF_USE_GREEN_LED=0
export OF_MAINTAINER="unfly93"
export FOX_USE_TWRP_RECOVERY_IMAGE_BUILDER=1
export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
export OF_ALLOW_DISABLE_NAVBAR=0
export OF_FIX_DECRYPTION_ON_DATA_MEDIA=1
export FOX_DISABLE_UPDATEZIP=1
export FOX_DELETE_AROMAFM=1
export FOX_DELETE_MAGISK_ADDON=1
export FOX_DELETE_INITD_ADDON=1
export FOX_REMOVE_AAPT=1
export FOX_EXCLUDE_NANO_EDITOR=1

source build/envsetup.sh
lunch twrp_pdx206-eng
mka adbd recoveryimage
```

### GitHub Actions

Automated builds are configured in `.github/workflows/build_orangefox.yml` (`workflow_dispatch`), producing `recovery.img` and `recovery.img.sha256` (`FOX_DISABLE_UPDATEZIP=1`).

## Flash Instructions

```bash
fastboot flash recovery orangefox-12.1-pdx206-stock-1.0.0.img
```

> Only flash the `recovery` partition. Do NOT modify `boot` or `dtbo`.
