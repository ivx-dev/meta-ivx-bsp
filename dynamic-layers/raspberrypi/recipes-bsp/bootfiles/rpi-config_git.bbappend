# The board's own headphone socket as a sound card. In config.txt `dtparam=audio=on` stands after the screen's overlay, which has a parameter
# `audio` of its own and takes it: the kernel was then started with snd_bcm2835.enable_headphones=0. An empty `dtoverlay=` ends the overlay's part.
do_deploy:append:raspberrypi4-64() {
    grep -qx 'dtparam=audio=on' $CONFIG || bbfatal "config.txt has no dtparam=audio=on any more: look at the headphone socket again"
    sed -i 's/^dtparam=audio=on$/dtoverlay=\ndtparam=audio=on/' $CONFIG
}
