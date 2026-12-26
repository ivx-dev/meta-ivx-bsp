SUMMARY = "The bench board's clock shows the hour of the building machine's place"
DESCRIPTION = "It sets /etc/localtime, by its script alone: so it comes over the air too, in a bundle of the application, to a board \
whose image shows UTC. Taken out again, the clock shows UTC as before."
LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/Apache-2.0;md5=89aea4e17d99a7cacdbeed46a0096b10"
inherit allarch
IVX_BENCH_ZONE ?= "${@os.path.realpath('/etc/localtime').partition('/zoneinfo/')[2] or 'UTC'}"
# The version is the zone's: another zone is another package.
PV = "1.0+${@d.getVar('IVX_BENCH_ZONE').lower().replace('/', '.').replace('_', '').replace('-', '')}"
ALLOW_EMPTY:${PN} = "1"
RDEPENDS:${PN} = "tzdata-core"
# systemd is not asked: it may be deaf while packages are laid. A zone that the board does not know leaves the clock as it is.
pkg_postinst:${PN}() {
    if [ -e $D${datadir}/zoneinfo/${IVX_BENCH_ZONE} ]; then
        ln -sfn ${datadir}/zoneinfo/${IVX_BENCH_ZONE} $D${sysconfdir}/localtime
        echo ${IVX_BENCH_ZONE} > $D${sysconfdir}/timezone
    fi
}
pkg_postrm:${PN}() {
    if [ "$1" = 0 ]; then
        ln -sfn ${datadir}/zoneinfo/UTC $D${sysconfdir}/localtime
        echo UTC > $D${sysconfdir}/timezone
    fi
}
