# The bench Pi 4 has no disk for the maps: they are one file, a squashfs, sent once over the air by Mender's own module `single-file`
# to /var/lib/ivx/maps/ivx-maps.img (README.md). An update of the application leaves it alone.
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI:append:raspberrypi4-64 = " file://from-a-file.conf file://ivx-maps.path"
# All of it is the bundle's, so that the plugin's package has files in its own places alone and the depot can carry it.
RDEPENDS:ivx-navigation-system:append:raspberrypi4-64 = " kernel-module-squashfs"
do_install:append:raspberrypi4-64() {
    install -D -m 0644 ${UNPACKDIR}/from-a-file.conf ${D}${systemd_system_unitdir}/data-maps.mount.d/from-a-file.conf
    install -D -m 0644 ${UNPACKDIR}/ivx-maps.path ${D}${systemd_system_unitdir}/ivx-maps.path
    install -d ${D}${systemd_system_unitdir}/multi-user.target.wants
    ln -s ../ivx-maps.path ${D}${systemd_system_unitdir}/multi-user.target.wants/ivx-maps.path
}
FILES:ivx-navigation-system:append:raspberrypi4-64 = " ${systemd_system_unitdir}/data-maps.mount.d ${systemd_system_unitdir}/ivx-maps.path ${systemd_system_unitdir}/multi-user.target.wants"
pkg_postinst:ivx-navigation-system:append:raspberrypi4-64() {
    if [ -z "$D" ]; then
        systemctl daemon-reload || true
        systemctl start ivx-maps.path || true
    fi
}
