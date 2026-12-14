# Windows on creek: USB host boot + manual driver install

## Default boot (since 2026-10-01): Windows
Slot **b** is active: `boot_b` = Mu UEFI (`Mu-creek-v4-DEFAULT-WIN-RELEASE.img`), a 3 s menu
(Windows / Fastboot / Power off), then Windows. Power on without a PC -> Windows; Windows
"Restart" comes back to Windows.
- Android: `ssh s8build ~/work/creek-boot.sh android` (= `fastboot set_active a; fastboot reboot`).
  Slot a stays active (HyperOS, TWRP via Vol+ / `adb reboot recovery`) until switched back.
- Back to Windows: `ssh s8build ~/work/creek-boot.sh windows`.
- Fastboot from any state: Vol- + Power (or the menu item).

## Boot with USB (keyboard/mouse/flash via hub)
1. Phone in bootloader fastboot (`fastboot getvar is-userspace` -> `no`), cable to the laptop.
2. `ssh s8build fastboot boot ~/work/win/uefi/Mu-creek-v4-GOOD-usb-host-20261001.img`
   (= `Mu-creek-v4-OTG3-RELEASE.img`, sha256 `dba80b96…bfcdfb`; rebuild with `uefi/build_creek_uefi.sh`)
3. Wait for `>>> UNPLUG PC CABLE, PLUG THE HUB NOW (60 s) <<<` on screen, then swap the
   laptop cable for the hub. `OTG ON` = 5 V on the port; boot continues after 3 s.
   (The charger refuses OTG while the PC powers VBUS, so the swap must happen at this prompt.)
4. Pick Windows in Boot Manager (power button works there).
5. Shut down via Start -> Shut down (keeps NTFS clean). Reboot lands in Android/fastboot:
   the UEFI is RAM-only, start again from step 1.

## Manual driver install (from a flash drive)
Package = CI artifact `CreekTouch-arm64` + `install.cmd` (copied to the flash as `creek-woa\CreekTouch`).
1. Set the correct date in Windows (it boots at 2022-05-07; certs from before this fix fail with 0x800B0101).
2. Right-click `install.cmd` -> Run as administrator. It adds `creek-woa-test.cer` to Root +
   TrustedPublisher, removes an old `Root\CreekTouch` and runs `devcon install CreekTouch.inf Root\CreekTouch`.
   Output: `install.log` next to the script.
3. Accept the "install driver from creek-woa" prompt.
4. Driver log: `C:\CreekTouch.log` (copy it to the flash and hand it back for analysis).

Test signing is already on in BCD.
