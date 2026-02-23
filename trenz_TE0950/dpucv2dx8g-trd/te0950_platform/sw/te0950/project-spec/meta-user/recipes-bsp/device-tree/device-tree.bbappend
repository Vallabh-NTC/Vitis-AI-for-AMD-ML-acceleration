FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# SRC_URI:append = " file://system-user.dtsi"
SRC_URI:append = " file://system-user.dtsi file://system-user-hdmi.dtsi"

require ${@'device-tree-sdt.inc' if d.getVar('SYSTEM_DTFILE') != '' else ''}
