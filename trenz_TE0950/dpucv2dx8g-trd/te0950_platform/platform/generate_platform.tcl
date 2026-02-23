#******************************************************************************
# Copyright (C) 2020-2022 Xilinx, Inc. All rights reserved.
# Copyright (C) 2022-2023 Advanced Micro Devices, Inc. All rights reserved.
# SPDX-License-Identifier: MIT
#******************************************************************************

# puts "######### $argv0 #########"

# parsing options
set options [dict create {*}$argv]

set xsa_path [dict get $options xsa_path]
set platform_name [dict get $options platform_name]
set emu_xsa_path [dict get $options emu_xsa_path]
set platform_out [dict get $options platform_out]
set boot_dir_path [dict get $options boot_dir_path]
set img_dir_path [dict get $options img_dir_path]
set hdmi_en [dict get $options hdmi_en]

puts "INFO: HDMI_EN = $hdmi_en"

set plat_arg [list]
if {$xsa_path ne "" && [file exists $xsa_path]} {
  lappend plat_arg -hw
  lappend plat_arg $xsa_path
}
if {$emu_xsa_path ne "" && [file exists $emu_xsa_path]} {
  lappend plat_arg -hw_emu
  lappend plat_arg $emu_xsa_path
}

platform create -name $platform_name -desc " A base platform targeting VE2302 which is the first Versal AI Edge series evaluation kit, enabling designers to develop solutions using AI and DSP engines capable of delivering over 100X greater compute performance compared to current server class CPUs. This board includes 4GB LPDDR4 component, 34 AI engines, 464 DSP engines, Dual-Core Arm® Cortex®-A72 and Dual-Core Cortex-R5." {*}$plat_arg -out $platform_out -no-boot-bsp

domain create -name aiengine -os aie_runtime -proc {ai_engine}
domain config -qemu-data $boot_dir_path
domain create -name xrt -proc psv_cortexa72 -os linux -sd-dir $img_dir_path
domain config -boot $boot_dir_path
domain config -generate-bif

domain config -qemu-data $boot_dir_path

platform generate
