require recipes-core/images/petalinux-image-minimal.bb
DESCRIPTION = "docker custom image"
LICENSE = "MIT"

IMAGE_INSTALL_append = " docker docker-ce-contrib nano python3-docker-compose"
# Add extra space (in KB) for Docker images (10Gib)
IMAGE_ROOTFS_EXTRA_SPACE = "10485760"
