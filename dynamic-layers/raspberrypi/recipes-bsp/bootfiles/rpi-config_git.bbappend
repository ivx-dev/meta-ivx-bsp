# The board's own headphone socket as a sound card. In config.txt `dtparam=audio=on` stands after the screen's overlay, which has a parameter
# `audio` of its own and takes it: the kernel was then started with snd_bcm2835.enable_headphones=0. An empty `dtoverlay=` ends the overlay's part.
# A function after do_deploy: AGL's layer adds that line in an append, which would come after one of ours.
do_deploy[postfuncs] += "${IVX_AUDIO_PARAM}"
IVX_AUDIO_PARAM = ""
IVX_AUDIO_PARAM:raspberrypi4-64 = "ivx_audio_param"
ivx_audio_param() {
    CONFIG=${DEPLOYDIR}/${BOOTFILES_DIR_NAME}/config.txt
    grep -qx 'dtparam=audio=on' $CONFIG || bbfatal "config.txt has no dtparam=audio=on any more: look at the headphone socket again"
    sed -i 's/^dtparam=audio=on$/dtoverlay=\ndtparam=audio=on/' $CONFIG
}
