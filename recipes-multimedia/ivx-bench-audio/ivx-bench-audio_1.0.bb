SUMMARY = "The bench board's sound goes to its headphone socket"
LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/Apache-2.0;md5=89aea4e17d99a7cacdbeed46a0096b10"
SRC_URI = "file://70-ivx-bench-audio.conf"
S = "${UNPACKDIR}"
COMPATIBLE_MACHINE = "raspberrypi4-64"
PACKAGE_ARCH = "${MACHINE_ARCH}"
do_configure[noexec] = "1"
do_compile[noexec] = "1"
do_install() {
    install -D -m 0644 ${S}/70-ivx-bench-audio.conf ${D}${sysconfdir}/wireplumber/wireplumber.conf.d/70-ivx-bench-audio.conf
}
CONFFILES:${PN} = "${sysconfdir}/wireplumber/wireplumber.conf.d/70-ivx-bench-audio.conf"
RDEPENDS:${PN} = "wireplumber"
