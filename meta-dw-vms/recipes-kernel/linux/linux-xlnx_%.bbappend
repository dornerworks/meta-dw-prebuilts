SRC_URI += "file://bsp.cfg \
            file://user_2022-03-24-19-00-00.cfg \
            "
SRC_URI += "file://virtio-net.scc"
KERNEL_FEATURES_append = " bsp.cfg"
FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"
