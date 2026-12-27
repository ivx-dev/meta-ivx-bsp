# The Pi 4 decodes H.264 in its chip, by the kernel's module bcm2835-codec (conf/layer.conf puts it into the base), and gives NV12.
# The bridge makes BGRx of it: with NV12 the System UI converts every picture on its main thread and stands still.
IVX_AA_DECODER:raspberrypi4-64 = "v4l2h264dec"
IVX_AA_CONVERT:raspberrypi4-64 = "videoconvert!video/x-raw,format=BGRx"
RDEPENDS:${PN}:append:raspberrypi4-64 = " gstreamer1.0-plugins-good-video4linux2"
