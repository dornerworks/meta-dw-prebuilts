IMAGE_INSTALL_append = " ssh scp"
IMAGE_FEATURES_append = " allow-root-login"

IMAGE_INSTALL_append_u96v2-sbc= "\
        ultra96-wpa \
        wilc3000-fw \
        wilc\
        ultra96-misc \
    "