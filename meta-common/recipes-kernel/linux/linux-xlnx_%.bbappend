#SRC_URI += "file://bsp.cfg \
#            "
SRC_URI += "file://virtio-net.scc"
SRC_URI += "file://va-bits.scc"
#KERNEL_FEATURES_append = " bsp.cfg"
FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"
