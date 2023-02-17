require recipes-core/images/petalinux-image-minimal.bb

IMAGE_INSTALL_append = " ssh"
IMAGE_FEATURES_append = " allow-root-login"

IMAGE_INSTALL_remove = "\
    meson \
    openssh-sftp-server \
    "

IMAGE_INSTALL_append_u96v2-sbc = "\
    ultra96-wpa \
    wilc3000-fw \
    wilc\
    ultra96-misc \
    "

BAD_RECOMMENDATIONS += "udev-hwdb eudev-hwdb avahi-daemon avahi-autoipd"