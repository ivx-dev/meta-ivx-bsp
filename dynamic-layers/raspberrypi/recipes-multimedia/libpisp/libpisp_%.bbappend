# libpisp's meson build looks for Boost even with logging disabled, and when
# the target sysroot has none, meson's fallback scan accepts the build host's
# /usr (adding -I/usr/include to a cross compile). A target Boost in the
# sysroot is found first, so the host's is never reached.
DEPENDS += "boost"

# meson writes the libraries' full paths in the build machine's sysroot into the .pc file.
do_install:append() {
    sed -i -E 's#${RECIPE_SYSROOT}[^ ]*/lib([^/ ]+)\.so[.0-9]*#-l\1#g' ${D}${libdir}/pkgconfig/libpisp.pc
}
