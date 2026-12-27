# The Pi 4 decodes H.264 in its chip, by the kernel's module bcm2835-codec (conf/layer.conf puts it into the base), and gives NV12 itself.
IVX_AA_DECODER:raspberrypi4-64 = "v4l2h264dec"
IVX_AA_CONVERT:raspberrypi4-64 = "video/x-raw,format=NV12"
RDEPENDS:${PN}:append:raspberrypi4-64 = " gstreamer1.0-plugins-good-video4linux2"
