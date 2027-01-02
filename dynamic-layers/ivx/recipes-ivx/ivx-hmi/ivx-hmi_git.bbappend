# The bench board is worked with a mouse: its arrow stays (ivx-hmi, system-ui/README.md). A car has none and shows none.
do_install:append:raspberrypi4-64() {
    printf '%s\n' "# The bench has a mouse." "IVX_POINTER=1" >> ${D}${sysconfdir}/ivx/system-ui.env
}

# The bench has the car's two dials, boards on USB (meta-ivx, ivx-hmi's PACKAGECONFIG dials). Until one is plugged in, nothing of it runs.
PACKAGECONFIG:append:raspberrypi4-64 = " dials"
