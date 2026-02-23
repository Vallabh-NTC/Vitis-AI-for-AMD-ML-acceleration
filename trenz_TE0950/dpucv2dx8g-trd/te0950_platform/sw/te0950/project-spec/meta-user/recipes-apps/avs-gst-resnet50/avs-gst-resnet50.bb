SUMMARY = "Avnet-Silica Vitis AI Example"
SECTION = "PETALINUX/apps"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

DEPENDS += "opencv vart glib-2.0 gstreamer1.0 gstreamer1.0-plugins-base"

FILESEXTRAPATHS:prepend := "${THISDIR}/src:"

SRC_URI = "file://CMakeLists.txt \
	   file://main.cpp \
	   file://common.h \
	   file://common.cpp \
	   file://utils.h \
	   file://utils.cpp \
	   file://gstPipeline.cpp \
	   file://gstPipeline.h \
	   file://vai_benchmark.cpp \
	   file://vai_benchmark.h \
	   file://word_list.inc \
	   file://images/test/ \
	   file://images/logo.jpg \
     file://images/bg.jpg \
     file://images/pipe.txt \
	   file://model/resnet50.xmodel"

S = "${WORKDIR}"

inherit cmake pkgconfig

EXTRA_OECMAKE = ""


do_install() {
	install -d ${D}${bindir}
	install -m 0755 avs-gst-resnet50 ${D}${bindir}

	install -d ${D}${datadir}/avs
	install -d ${D}${datadir}/avs/resnet50
	install -d ${D}${datadir}/avs/resnet50/images
	install -m 0644 ${S}/images/logo.jpg ${D}${datadir}/avs/resnet50
  install -m 0644 ${S}/images/pipe.txt ${D}${datadir}/avs/resnet50
  install -m 0644 ${S}/images/bg.jpg ${D}${datadir}/avs/resnet50
	install -m 0644 ${S}/model/resnet50.xmodel ${D}${datadir}/avs/resnet50
	cp -r ${S}/images/test/* ${D}${datadir}/avs/resnet50/images/
}

FILES:${PN} += "${datadir}/avs/resnet50/images/"
FILES:${PN} += "${datadir}/avs/resnet50/logo.jpg"
FILES:${PN} += "${datadir}/avs/resnet50/bg.jpg"
FILES:${PN} += "${datadir}/avs/resnet50/pipe.txt"
FILES:${PN} += "${datadir}/avs/resnet50/resnet50.xmodel"
