FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append = " file://bsp.cfg \
                   file://0001-ov9282_fix.patch \
                   file://0001-drm_atomic_helper-suppress-vblank-timed-out-warning-.patch \
                   file://0001-custom-patches.patch \
                   file://0002-drm_vblank-suppress-vblank-timed-out-warning-message.patch"
KERNEL_FEATURES:append = " bsp.cfg"