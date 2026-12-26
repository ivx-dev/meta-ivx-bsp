# meta-ivx-bsp
Hardware-specific configurations and BSP integration

## M0 target profiles

Run `scripts/ci host` to validate the two candidate profiles. The layer
reserves a BSP collection without replacing an upstream machine definition.

- [Pi 4](targets/pi4.json) uses the upstream setup name and its actual
  64-bit machine. Measure HDMI rotation, touch mapping, graphics, USB load
  and audio. The metadata profile alone supplies no boot evidence.
- [Dragon Q6A](targets/q6a.json) is a source investigation. Both the Radxa
  and Qualcomm layers declare the collection `qcom`. Keep them isolated.
  Test the Radxa machine with its `lts-linux-firmware-mixin` dependency
  before selecting any provider. Avoid importing the vendor distro.

The [board investigation](https://github.com/ivx-dev/ivx-docs/blob/1a5bb29e74c4acdc362b3057d0e99ca6edbacbb1/research/agl/boards.md)
records the source pins. Before promotion collect layer and provider lists,
a successful metadata parse, kernel configuration, approved firmware list,
build record and a separate cold-boot report for each board.

## Pi 4 kernel and libpisp

`dynamic-layers/raspberrypi` turns on TIPC (IVX-PLT-002) in the Raspberry Pi
kernel and gives libpisp a target Boost, without which its build picks up the
build host's.

## Pi 4: display and trial installation

`conf/layer.conf` sets the bench board's display (the setting is meta-ivx's).
`dynamic-layers/ivx` leaves the mouse's arrow on the screen.

`dynamic-layers/navigation` reads the maps from a file, `/var/lib/ivx/maps/ivx-maps.img`, for the board has no disk
for them. The file is a squashfs of what ivx-nav-plugin's `maps/disk.sh` lays out, and goes to the board once, with
Mender's module `single-file`; no update of the application carries it.

`ivx-bench-zone` sets the clock to the building machine's zone (`IVX_BENCH_ZONE` names another).

`scripts/pi4-trial` puts an image beside the system on a board's card, in free
space behind partition 2, and starts it once with the boot loader's `tryboot`.
Any other restart gives the old system again. Rehearsed on a copy of a card in
an emulator guest; the one-shot start itself can only be tried on a board.
