# puts "######### $argv0 #########"

# Set the reference directory for source file relative paths (by default the value is script directory path)
set origin_dir "."
set proj_name "TE0950_VAI"
set bd_name "vu_sys"
set build_dir $origin_dir
set src_dir $build_dir/../sources
set constr_dir $src_dir/constr
set tcl_dir $build_dir/../tcl
set board_dir $build_dir/../board_files

set_param board.repoPaths $board_dir

# Create project
create_project ${proj_name} . -part xcve2302-sfva784-1LP-e-S
set_property BOARD_PART trenz.biz:te0950_23_1lse:part0:1.1 [current_project]

# Set IP repository paths
set obj [get_filesets sources_1]
set_property "ip_repo_paths" "[file normalize "$build_dir/ip"]" $obj

# Rebuild user ip_repo's index before adding any source files
update_ip_catalog -rebuild


# Set platform project properties
set obj [current_project]
set_property -name "target_language" -value "VHDL" -objects $obj
set_property -name "enable_vhdl_2008" -value "1" -objects $obj

# Set the directory path for the new project
set proj_dir [get_property directory [current_project]]

source $tcl_dir/create_bd.tcl
source $tcl_dir/plat.tcl

make_wrapper -files [get_files ../build/$proj_name.srcs/sources_1/bd/$bd_name/$bd_name.bd] -top

add_files -norecurse ../build/$proj_name.gen/sources_1/bd/$bd_name/hdl/vu_sys_wrapper.vhd
set_property synth_checkpoint_mode None [get_files ../build/$proj_name.srcs/sources_1/bd/$bd_name/$bd_name.bd]
generate_target all [get_files ../build/$proj_name.srcs/sources_1/bd/$bd_name/$bd_name.bd]

# Set 'constrs_1' fileset object
set obj [get_filesets constrs_1]

# Add/Import constrs file and set constrs file properties
set file "[file normalize "$constr_dir/top.xdc"]"
set file_added [add_files -norecurse -fileset $obj [list $file]]

update_compile_order -fileset sources_1
validate_bd_design

