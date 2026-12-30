# Jumpcoin (JUMP) — Trezor Firmware Integration

PR-ready coin definition, icons, and multi-model build script for **all 4 Trezor models**:
- **T1B1** (Model One)
- **T2T1** (Model T)
- **T2B1** (Safe 3)
- **T3T1** (Safe 5)

## PR Sequence
1. Submit `~/slips-pr` (commit `9051457`, SLIP-44 coin type **`31242`**) to `satoshilabs/slips` FIRST.
2. Push this repo to GitHub (e.g. `jumpcoin/trezor-jumpcoin`) and open PR against `trezor/trezor-firmware` once SLIP-44 is merged.
3. Run `./build_all_trezor_models.sh` to build unsigned test firmware for all 4 models.

> **PoS Transaction Format Note:** Jumpcoin uses a 4-byte LE `nTime` timestamp after `version` (`timestamp: true`). Official signed production firmware requires Trezor team review; custom firmware built with `build_all_trezor_models.sh` runs unsigned in the Trezor emulator or developer devices.
