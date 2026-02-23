#******************************************************************************
# Copyright (C) 2020-2022 Xilinx, Inc. All rights reserved.
# Copyright (C) 2022-2023 Advanced Micro Devices, Inc. All rights reserved.
# SPDX-License-Identifier: MIT
#******************************************************************************

CWD = $(shell readlink -f .)
RM = rm -rf

XSA ?= $(CWD)/../../hw/build/TE0950_VAI.xsa
SYSTEM_XSA = $(CWD)/project-spec/hw-description/system.xsa
PETA_FILES += $(CWD)/images/linux/boot.scr
PETA_FILES += $(CWD)/images/linux/bl31.elf
PETA_FILES += $(CWD)/images/linux/u-boot.elf
PETA_FILES += $(CWD)/images/linux/system.dtb
PETA_FILES += $(CWD)/images/linux/Image
PETA_FILES += $(CWD)/images/linux/rootfs.ext4
BOOT_IMAGE = $(CWD)/images/linux/BOOT.BIN

SW_DIR    = $(CWD)/../../sw/build
BOOT_DIR  = $(SW_DIR)/platform/boot
IMAGE_DIR = $(SW_DIR)/platform/image
ROOTFS_DIR = $(SW_DIR)/platform/filesystem
SW_FILES  += $(IMAGE_DIR)/boot.scr
SW_FILES  += $(BOOT_DIR)/u-boot.elf
SW_FILES  += $(BOOT_DIR)/bl31.elf

PLNX_WIC_ARGS = --bootfiles "BOOT.BIN boot.scr Image system.dtb"
PLNX_WIC_ARGS += -w project-spec/configs/sdimage.wks
PLNX_BOOT_ARGS = --u-boot --qemu-rootfs no
PLNX_BOOT_ARGS += --bif project-spec/configs/bootgen.bif

.PHONY: help
help:
	@echo 'Usage:'
	@echo ''
	@echo '  make all BUILD_ONNX=<0/1>'
	@echo '    This rule builds all'
	@echo '    BUILD_ONNX needs externel network. on xcd defalut value is 0'
	@echo ''
	@echo '  make wic'
	@echo '    This rule builds an SD card wic image.'
	@echo ''
	@echo '  make boot'
	@echo '    This rule builds a boot image (BOOT.BIN).'
	@echo ''
	@echo '  make linux XSA=<xsa/dir> '
	@echo '    This rule builds a full Linux image. It is always executed'
	@echo '    unconditionally. The yocto build system tracks changes and'
	@echo '    performs an incremental build on subsequent runs.'
	@echo '    Defalue XSA location: ${XSA}'
	@echo ''
	@echo '  make sdk'
	@echo '    This rule builds an SDK.'
	@echo ''
	@echo '  make spfm'
	@echo '    This rule will export platform needed boot files for further'
	@echo '    pl intergration.'
	@echo ''
	@echo '  make clean'
	@echo '    This rule clean files generated while building'
	@echo ''



.PHONY: config
config: $(SYSTEM_XSA)
$(SYSTEM_XSA): $(XSA)
	petalinux-config --get-hw-description $(XSA) --silentconfig

.PHONY: linux
linux: $(SYSTEM_XSA) $(PETA_FILES)
$(PETA_FILES):
	petalinux-config -c kernel --silentconfig
	petalinux-config -c rootfs --silentconfig
	# TODO: delete for other bash environment build
	#cp -vrf /group/dphi_algo_scratch_07/yey/downloads build/
	petalinux-build

xrt: $(SYSTEM_XSA)
	petalinux-config -c xrt --silentconfig

zocl: $(SYSTEM_XSA)
	petalinux-config -c zocl --silentconfig

.PHONY: sdk
sdk:  $(SYSTEM_XSA)
	petalinux-build --sdk

.PHONY: spfm
spfm:  $(SW_FILES)
$(SW_FILES): $(SYSTEM_XSA) $(PETA_FILES)
	@mkdir -p $(BOOT_DIR) $(IMAGE_DIR) $(ROOTFS_DIR)
	@cp -f images/linux/boot.scr   $(IMAGE_DIR)/boot.scr
	@cp -f images/linux/system.dtb $(IMAGE_DIR)/system.dtb
	@cp -f images/linux/Image      $(IMAGE_DIR)/Image
	@cp -f images/linux/bl31.elf   $(BOOT_DIR)/bl31.elf
	@cp -f images/linux/system.dtb ${BOOT_DIR}/system.dtb
	@cp -f images/linux/u-boot.elf $(BOOT_DIR)/u-boot.elf
	@cp -f images/linux/rootfs.tar.gz $(ROOTFS_DIR)/rootfs.tar.gz
	@cp -f images/linux/rootfs.ext4   $(ROOTFS_DIR)/rootfs.ext4

.PHONY: all
all: config linux spfm

.PHONY: boot
boot: $(BOOT_IMAGE)
$(BOOT_IMAGE):
	$(info "BOOT image for platforms")
	@if [ -f project-spec/hw-description/*.pdi ]; then  \
		echo "INFO: BOOT image generation started...";  \
		petalinux-package --force --boot $(PLNX_BOOT_ARGS);  \
	else  \
		echo "WARNING: "hw.bit" file not found. Skipping BOOT image generation.";  \
	fi

.PHONY: wic
wic: $(BOOT_IMAGE)
	petalinux-package --wic $(PLNX_WIC_ARGS)
		
clean:
	-@$(RM) build images project-spec/hw-description/*.xsa project-spec/hw-description/*.pdi project-spec/hw-description/vu_sys_wrapper_1*
