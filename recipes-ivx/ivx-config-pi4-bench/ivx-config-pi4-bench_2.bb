SUMMARY = "What is set for the Raspberry Pi 4 on the bench: its clock's zone and its sound"
DESCRIPTION = "See the class ivx-config (meta-ivx). It comes with the bundle, so the sound is changed by an update. A base from before 27 December \
2026 also has ivx-bench-audio: that says the same of the monitor and of the headphone socket, and nothing of the array."
IVX_CONFIG_DEVICE = "ivx-pi4"
SRC_URI = "file://pi4-audio.conf"
S = "${UNPACKDIR}"
IVX_CONFIG_AUDIO = "pi4-audio.conf"
inherit ivx-config
