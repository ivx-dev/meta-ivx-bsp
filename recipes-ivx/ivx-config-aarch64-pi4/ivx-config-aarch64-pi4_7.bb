SUMMARY = "What is set for the Raspberry Pi 4 on the bench: its clock's zone, its sound, its headphone socket, Nina's microphone and Android Auto's picture"
DESCRIPTION = "Until number 6 its name was ivx-config-pi4-bench: an update names that one as gone. See the class ivx-config (meta-ivx). It comes with the bundle, so the sound is changed by an update. A base from before 27 December \
2026 also has ivx-bench-audio: that says the same of the monitor and of the headphone socket, and nothing of the array."
IVX_CONFIG_DEVICE = "ivx-pi4"
SRC_URI = "file://pi4-audio.conf file://pi4-android-auto.env file://pi4-nina.env file://pi4-board.conf"
S = "${UNPACKDIR}"
IVX_CONFIG_AUDIO = "pi4-audio.conf"
IVX_CONFIG_ANDROID_AUTO = "pi4-android-auto.env"
IVX_CONFIG_NINA = "pi4-nina.env"
IVX_CONFIG_BOARD = "pi4-board.conf"
inherit ivx-config
