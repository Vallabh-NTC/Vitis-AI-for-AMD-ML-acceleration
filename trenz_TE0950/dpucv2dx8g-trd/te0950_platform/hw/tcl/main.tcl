# (C) Copyright 2023 - 2024 Xilinx, Inc.
# SPDX-License-Identifier: Apache-2.0

# puts "######### $argv0 #########"

# parse arguments
for { set i 0 } { $i < $argc } { incr i } {
  # jobs
  if { [lindex $argv $i] == "-jobs" } {
    incr i
    set jobs [lindex $argv $i]
  }
  if { [lindex $argv $i] == "-hdmi_en" } {
    incr i
    set ::hdmi_en [lindex $argv $i]
  }
}

# set to maximum ... tool set its maximum
set_param general.maxThreads 32

# Set the reference directory for source file relative paths (by default the value is script directory path)
set origin_dir "."
set proj_name "TE0950_VAI"
set bd_name "vu_sys"
set build_dir $origin_dir
set src_dir $build_dir/../sources
set constr_dir $src_dir/constr
set ip_dir $src_dir/ip_lib
set hdl_dir $src_dir/hdl
set tcl_dir $build_dir/../tcl
set board_dir $build_dir/../board_files


set_param board.repoPaths $board_dir

# Create project
create_project -name ${proj_name} -force -dir . -part xcve2302-sfva784-1LP-e-S
set_property BOARD_PART trenz.biz:te0950_23_1lse:part0:1.1 [current_project]

# Set platform project properties
set obj [current_project]
set_property -name "target_language" -value "VHDL" -objects $obj
set_property -name "enable_vhdl_2008" -value "1" -objects $obj


# Set the directory path for the new project
set proj_dir [get_property directory [current_project]]


# Set current bd instance as root of current design
#set parentCell [get_bd_cells /]
#set parentObj [get_bd_cells $parentCell]
#current_bd_instance $parentObj


#get ip and repo
set_property IP_REPO_PATHS $ip_dir [current_fileset]
update_ip_catalog -rebuild

import_files $hdl_dir


source $tcl_dir/vu_sys.tcl

make_wrapper -files [get_files ../build/$proj_name.srcs/sources_1/bd/$bd_name/$bd_name.bd] -top
add_files -norecurse ../build/$proj_name.gen/sources_1/bd/$bd_name/hdl/vu_sys_wrapper.vhd

# Set 'constrs_1' fileset object
set obj [get_filesets constrs_1]

# Add/Import constrs file and set constrs file properties
set file "[file normalize "$constr_dir/top.xdc"]"
set file_added [add_files -norecurse -fileset $obj [list $file]]

if { $::hdmi_en == 1 } {
  set file "[file normalize "$constr_dir/hdmi.xdc"]"
  set file_added [add_files -norecurse -fileset $obj [list $file]]
}

update_compile_order
set_property top ${bd_name}_wrapper [current_fileset]
update_compile_order -fileset sources_1

save_bd_design
validate_bd_design


# setting Platform level param to have PDI in hw xsa
set_param platform.forceEnablePreSynthPDI true

# Set Platform properties
set_property platform.design_intent.server_managed "false" [current_project]
set_property platform.design_intent.external_host "false" [current_project]
set_property platform.design_intent.datacenter "false" [current_project]
set_property platform.design_intent.embedded "true" [current_project]
set_property platform.default_output_type "xclbin" [current_project]
set_property platform.extensible "true" [current_project]
set_property platform.uses_pr  "false" [current_project]
set_property strategy Performance_ExploreWithRemap [get_runs impl_1]
set_property platform.full_pdi_file "$proj_dir/${proj_name}.runs/impl_1/${bd_name}_wrapper.pdi" [current_project]

# Step2 Generate IPs and Implement design
generate_target all [get_files $proj_dir/${proj_name}.srcs/sources_1/bd/$bd_name/${bd_name}.bd]
set_property synth_checkpoint_mode Hierarchical [get_files $proj_dir/${proj_name}.srcs/sources_1/bd/$bd_name/${bd_name}.bd]
launch_runs synth_1 -jobs $jobs
wait_on_run synth_1

launch_runs impl_1 -to_step write_device_image -jobs $jobs
wait_on_run impl_1



# Step3 Generate XSA
write_hw_platform -hw -force -include_bit -file $build_dir/$proj_name.xsa
validate_hw_platform -verbose $build_dir/$proj_name.xsa
