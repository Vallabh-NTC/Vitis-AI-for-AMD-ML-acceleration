SUMMARY = "Streaming example of MIPI Camera"
SECTION = "PETALINUX/apps"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://cam-setup.sh"

RDEPENDS:${PN} += "bash"

S = "${WORKDIR}"

do_install() {
    install -d ${D}${bindir}
    install -m 0755 ${S}/cam-setup.sh ${D}${bindir}
}
