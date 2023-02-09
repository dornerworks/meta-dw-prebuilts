FILESEXTRAPATHS_prepend := "${THISDIR}/files:" 

SRC_URI_append_u96v2-sbc = "\
	file://system-conf.dtsi \
	file://pl.dtsi \
"
# No layers seem to be providing the correct pl.dtsi for ultra96v2
# So I grabbed one from the 2021.1 release of Avnet's BSP 

do_configure_append_ultra96() {
        if [ -e ${WORKDIR}/pl.dtsi ]; then
               cp ${WORKDIR}/pl.dtsi ${DT_FILES_PATH}/pl.dtsi
        fi
}