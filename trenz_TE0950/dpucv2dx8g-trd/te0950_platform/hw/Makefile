include ../user_config.mk


DIR_PRJ = $(shell pwd)
DIR_BUILD = ${DIR_PRJ}/build
DIR_TCL = ${DIR_PRJ}/tcl
VIVADO_ROOT := $(XILINX_VIVADO)
HLS_ROOT := $(XILINX_HLS)

RM = rm -f
RMDIR = rm -rf

VIVADO:=${VIVADO_ROOT}/bin/vivado
VITIS_HLS:=${HLS_ROOT}/bin/vitis_hls
# JOBS ?= $(shell nproc)

VIV_DESIGN = vu_sys

VIV_XSA = $(DIR_BUILD)/$(VIV_DESIGN).xsa
VIV_SRC = $(DIR_TCL)/main.tcl


ifndef VIVADO_ROOT
$(error Please source Xilinx Vivado 2022.2 tools first)
endif

# DTSI_FILE = ${DIR_PRJ}/../sw/te0950/project-spec/meta-user/recipes-bsp/device-tree/files/system-user.dtsi

.PHONY: all clean

all : hw hdmi

hw: $(VIV_XSA)
$(VIV_XSA): $(VIV_SRC)
	@mkdir -p ${DIR_BUILD}
	cd ${DIR_BUILD}; $(VIVADO) -mode batch -notrace -source $(VIV_SRC) -tclargs -jobs $(JOBS) -hdmi_en $(HDMI_EN)

create:
	@mkdir -p ${DIR_BUILD}
	cd ${DIR_BUILD}; $(VIVADO) -mode batch -nojournal -nolog -notrace -source ${DIR_TCL}/001-create_proj.tcl

bitstream:
	cd ${DIR_BUILD}; $(VIVADO) -mode batch -nojournal -nolog -notrace -source ${DIR_TCL}/002-build-the-bitstream.tcl -tclargs -jobs $(JOBS)

xsa:
	cd ${DIR_BUILD}; $(VIVADO) -mode batch -nojournal -nolog -notrace -source ${DIR_TCL}/003-export_xsa.tcl

hdmi:
	@echo '[INFO]: HDMI_EN = '${HDMI_EN}
	@echo '[INFO]: Modify '${DTSI_FILE}
ifeq ($(HDMI_EN), 1)
	sed -i 's/^\/\/ \/include\/ "system-user-hdmi.dtsi"/\/include\/ "system-user-hdmi.dtsi"/g' ${DIR_PRJ}/../${DTSI_FILE}
else
	sed -i 's/^\/include\/ "system-user-hdmi.dtsi"/\/\/ \/include\/ "system-user-hdmi.dtsi"/g' ${DIR_PRJ}/../${DTSI_FILE}
endif

clean:
	${RMDIR} ${DIR_BUILD}

