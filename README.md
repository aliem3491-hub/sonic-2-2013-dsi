# sonic-2-2013-dsi
based on the 3ds version
Work-in-progress Nintendo DSi port of the Sonic 2 (2013) RSDKv4 decompilation.

## Status
- Runs in DSi mode (133 MHz)
- Video/display working via `3DS/dsi_impl.cpp`
- Audio: WAV PCM loader implemented; Ogg/Vorbis music and SFX still WIP

## Requirements
- [devkitPro](https://devkitpro.org/) with `devkitARM`, `libnds`, and `calico`
- Your own legally obtained `Data.rsdk` (not included)

## Build
```bash
make -f Makefile.dsi

## Also to know
btw make a folder on your root of your sdcard name it s2dsi
