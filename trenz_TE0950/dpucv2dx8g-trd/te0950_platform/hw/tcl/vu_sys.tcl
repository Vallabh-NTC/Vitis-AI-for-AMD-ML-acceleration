catch {TE::UTILS::te_msg TE_BD-0 INFO "This block design tcl-file was generate with Trenz Electronic GmbH Board Part:trenz.biz:te0950_23_1lse:part0:1.0, FPGA: xcve2302-sfva784-1LP-e-S-es1 at 2024-03-25T20:58:26."}

# puts "######### $argv0 #########"

# variable hdmi_en
# set hdmi_en 0
puts "INFO: HDMI_EN = $::hdmi_en"


if { ![info exist TE::VERSION_CONTROL] } {
  namespace eval ::TE  {
    set ::TE::VERSION_CONTROL true
  }
}

################################################################
# Vivado Version Compatibility Check (Updated for 2025 Migration)
################################################################

# Original design generated in Vivado 2023.2
set scripts_vivado_version 2023.2
set current_vivado_version [version -short]

# Extract major.minor for numeric comparison
set script_major_minor [lrange [split $scripts_vivado_version "."] 0 1]
set current_major_minor [lrange [split $current_vivado_version "."] 0 1]

set script_version_num [expr {[lindex $script_major_minor 0] * 100 + [lindex $script_major_minor 1]}]
set current_version_num [expr {[lindex $current_major_minor 0] * 100 + [lindex $current_major_minor 1]}]

if { $current_version_num < $script_version_num } {
    error "ERROR: This BD Tcl script requires Vivado >= $scripts_vivado_version. Current version is $current_vivado_version."
} elseif { $current_version_num > $script_version_num } {
    puts "WARNING: BD Tcl script generated in Vivado $scripts_vivado_version but running in Vivado $current_vivado_version."
    puts "INFO: Proceeding with automatic IP upgrade compatibility mode."
}

################################################################
# This is a generated script based on design: vsys
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2023.2
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   common::send_gid_msg -ssname BD::TCL -id 2040 -severity "WARNING" "This script was generated using Vivado <$scripts_vivado_version> without IP versions in the create_bd_cell commands, but is now being run in <$current_vivado_version> of Vivado. There may have been major IP version changes between Vivado <$scripts_vivado_version> and <$current_vivado_version>, which could impact the parameter settings of the IPs."

}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source vsys_script.tcl


# The design that will be created by this Tcl script contains the following
# module references:
# width_converter, width_converter, width_converter, width_converter

# Please add the sources of those modules before sourcing this Tcl script.

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xcve2302-sfva784-1LP-e-S
   set_property BOARD_PART trenz.biz:te0950_23_1lse:part0:1.1 [current_project]
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name vu_sys

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_gid_msg -ssname BD::TCL -id 2001 -severity "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_gid_msg -ssname BD::TCL -id 2002 -severity "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES:
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_gid_msg -ssname BD::TCL -id 2003 -severity "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_gid_msg -ssname BD::TCL -id 2004 -severity "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_gid_msg -ssname BD::TCL -id 2005 -severity "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_gid_msg -ssname BD::TCL -id 2006 -severity "ERROR" $errMsg}
   return $nRet
}

set bCheckIPsPassed 1
##################################################################
# CHECK IPs
##################################################################
set bCheckIPs 1
if { $bCheckIPs == 1 } {

   if { $hdmi_en == 1 } {
     set list_check_ips "\
trenz.biz:user:iic_to_3wire:*\
xilinx.com:ip:axi_chip2chip:*\
xilinx.com:ip:axi_gpio:*\
xilinx.com:ip:axi_noc:*\
xilinx.com:ip:proc_sys_reset:*\
xilinx.com:ip:versal_cips:*\
xilinx.com:ip:smartconnect:*\
xilinx.com:ip:ai_engine:*\
xilinx.com:ip:axi_iic:*\
xilinx.com:ip:util_ds_buf:*\
xilinx.com:ip:v_hdmi_txss1:*\
xilinx.com:ip:clk_wizard:*\
xilinx.com:ip:xlslice:*\
xilinx.com:ip:xlconstant:*\
xilinx.com:ip:v_mix:*\
xilinx.com:ip:axis_vio:*\
xilinx.com:ip:xlconcat:*\
xilinx.com:ip:axi_intc:*\
xilinx.com:ip:axi_vip:*\
xilinx.com:ip:advanced_io_wizard:*\
"
  } else {
     set list_check_ips "\
trenz.biz:user:iic_to_3wire:*\
xilinx.com:ip:axi_chip2chip:*\
xilinx.com:ip:axi_gpio:*\
xilinx.com:ip:axi_noc:*\
xilinx.com:ip:proc_sys_reset:*\
xilinx.com:ip:versal_cips:*\
xilinx.com:ip:smartconnect:*\
xilinx.com:ip:ai_engine:*\
xilinx.com:ip:axi_iic:*\
xilinx.com:ip:util_ds_buf:*\
xilinx.com:ip:clk_wizard:*\
xilinx.com:ip:xlslice:*\
xilinx.com:ip:xlconstant:*\
xilinx.com:ip:v_mix:*\
xilinx.com:ip:axis_vio:*\
xilinx.com:ip:xlconcat:*\
xilinx.com:ip:axi_intc:*\
xilinx.com:ip:axi_vip:*\
xilinx.com:ip:advanced_io_wizard:*\
"
  }


   set list_ips_missing ""
   common::send_gid_msg -ssname BD::TCL -id 2011 -severity "INFO" "Checking if the following IPs exist in the project's IP catalog: $list_check_ips ."

   foreach ip_vlnv $list_check_ips {
      set ip_obj [get_ipdefs -all $ip_vlnv]
      if { $ip_obj eq "" } {
         lappend list_ips_missing $ip_vlnv
      }
   }

   if { $list_ips_missing ne "" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2012 -severity "ERROR" "The following IPs are not found in the IP Catalog:\n  $list_ips_missing\n\nResolution: Please add the repository containing the IP(s) to the project." }
      set bCheckIPsPassed 0
   }

}

##################################################################
# CHECK Modules
##################################################################
set bCheckModules 1
if { $bCheckModules == 1 } {
   set list_check_mods "\
width_converter\
width_converter\
width_converter\
width_converter\
"

   set list_mods_missing ""
   common::send_gid_msg -ssname BD::TCL -id 2020 -severity "INFO" "Checking if the following modules exist in the project's sources: $list_check_mods ."

   foreach mod_vlnv $list_check_mods {
      if { [can_resolve_reference $mod_vlnv] == 0 } {
         lappend list_mods_missing $mod_vlnv
      }
   }

   if { $list_mods_missing ne "" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2021 -severity "ERROR" "The following module(s) are not found in the project: $list_mods_missing" }
      common::send_gid_msg -ssname BD::TCL -id 2022 -severity "INFO" "Please add source files for the missing module(s) above."
      set bCheckIPsPassed 0
   }
}

if { $bCheckIPsPassed != 1 } {
  common::send_gid_msg -ssname BD::TCL -id 2023 -severity "WARNING" "Will not continue with creation of design due to the error(s) above."
  return 3
}

##################################################################
# DESIGN PROCs
##################################################################


# Hierarchical cell: phy
proc create_hier_cell_phy { parentCell nameHier } {

  variable script_folder
  variable hdmi_en

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_phy() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 link_in

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 link_in1

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:axis_rtl:1.0 link_in2


  # Create pins
  create_bd_pin -dir O -from 3 -to 0 TMDS_P
  create_bd_pin -dir O -from 3 -to 0 TMDS_N
  create_bd_pin -dir O intf_rdy
  create_bd_pin -dir I -type clk s_axis_video_aclk
  create_bd_pin -dir I bank0_pll_rst_pll
  create_bd_pin -dir O bank0_pll_locked
  create_bd_pin -dir I bank0_pll_clkin
  create_bd_pin -dir I -type clk link_in_clk
  create_bd_pin -dir I valid

  # Create instance: clock_pattern, and set properties
  set clock_pattern [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant clock_pattern ]
  set_property -dict [list \
    CONFIG.CONST_VAL {0b0000011111000001111100000111110000011111} \
    CONFIG.CONST_WIDTH {40} \
  ] $clock_pattern


  # Create instance: xlconcat_0, and set properties
  set xlconcat_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat xlconcat_0 ]
  set_property CONFIG.NUM_PORTS {2} $xlconcat_0


  # Create instance: xlconcat_1, and set properties
  set xlconcat_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat xlconcat_1 ]
  set_property CONFIG.NUM_PORTS {2} $xlconcat_1


  # Create instance: xlconcat_4, and set properties
  set xlconcat_4 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat xlconcat_4 ]
  set_property CONFIG.NUM_PORTS {3} $xlconcat_4


  # Create instance: advanced_io_wizard_0, and set properties
  set advanced_io_wizard_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:advanced_io_wizard advanced_io_wizard_0 ]
  set_property -dict [list \
    CONFIG.APPLICATION_TYPE {SOURCE_SYNCHRONOUS} \
    CONFIG.BUS0_DIR {TX} \
    CONFIG.BUS0_IO_TYPE {DIFF} \
    CONFIG.BUS0_SIG_NAME {txc} \
    CONFIG.BUS0_SIG_TYPE {Clk Fwd} \
    CONFIG.BUS1_DIR {TX} \
    CONFIG.BUS1_IO_TYPE {DIFF} \
    CONFIG.BUS1_NUM_PINS {3} \
    CONFIG.BUS1_SIG_NAME {txd} \
    CONFIG.BUS2_DIR {None} \
    CONFIG.BUS3_DIR {None} \
    CONFIG.BUS_DIR {0} \
    CONFIG.BUS_IOTYPE {2} \
    CONFIG.DATA_SPEED {1540} \
    CONFIG.ENABLE_BLI {1} \
    CONFIG.ENABLE_PLLOUT1 {0} \
    CONFIG.INPUT_CLK_FREQ {140.000} \
    CONFIG.PLL_CLK_SOURCE {BUFG_TO_PLL} \
    CONFIG.TRI_SELECT {1} \
    CONFIG.TX_SERIALIZATION_FACTOR {8} \
  ] $advanced_io_wizard_0


  # Create instance: width_converter_1, and set properties
  set block_name width_converter
  set block_cell_name width_converter_1
  if { [catch {set width_converter_1 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $width_converter_1 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }

  # Create instance: width_converter_2, and set properties
  set block_name width_converter
  set block_cell_name width_converter_2
  if { [catch {set width_converter_2 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $width_converter_2 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }

  # Create instance: width_converter_3, and set properties
  set block_name width_converter
  set block_cell_name width_converter_3
  if { [catch {set width_converter_3 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $width_converter_3 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }

  # Create instance: width_converter_4, and set properties
  set block_name width_converter
  set block_cell_name width_converter_4
  if { [catch {set width_converter_4 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $width_converter_4 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }

  # Create instance: xlconstant_0, and set properties
  set xlconstant_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant xlconstant_0 ]
  set_property -dict [list \
    CONFIG.CONST_VAL {0} \
    CONFIG.CONST_WIDTH {3} \
  ] $xlconstant_0


  # Create interface connections
  if { $hdmi_en == 1 } {
    connect_bd_intf_net -intf_net v_hdmi_txss1_0_LINK_DATA0_OUT [get_bd_intf_pins link_in] [get_bd_intf_pins width_converter_1/link_in]
    connect_bd_intf_net -intf_net v_hdmi_txss1_0_LINK_DATA1_OUT [get_bd_intf_pins link_in1] [get_bd_intf_pins width_converter_2/link_in]
    connect_bd_intf_net -intf_net v_hdmi_txss1_0_LINK_DATA2_OUT [get_bd_intf_pins link_in2] [get_bd_intf_pins width_converter_3/link_in]
  }

  # Create port connections
  connect_bd_net -net advanced_io_wizard_0_bank0_pll_clkout0 [get_bd_pins advanced_io_wizard_0/bank0_pll_clkout0] [get_bd_pins width_converter_1/out_clk] [get_bd_pins width_converter_2/out_clk] [get_bd_pins width_converter_3/out_clk] [get_bd_pins width_converter_4/out_clk]
  connect_bd_net -net advanced_io_wizard_0_bank0_pll_locked [get_bd_pins advanced_io_wizard_0/bank0_pll_locked] [get_bd_pins bank0_pll_locked]
  connect_bd_net -net advanced_io_wizard_0_intf_rdy [get_bd_pins advanced_io_wizard_0/intf_rdy] [get_bd_pins intf_rdy]
  connect_bd_net -net advanced_io_wizard_0_txc_n [get_bd_pins advanced_io_wizard_0/txc_n] [get_bd_pins xlconcat_1/In0]
  connect_bd_net -net advanced_io_wizard_0_txc_p [get_bd_pins advanced_io_wizard_0/txc_p] [get_bd_pins xlconcat_0/In0]
  connect_bd_net -net advanced_io_wizard_0_txd_n [get_bd_pins advanced_io_wizard_0/txd_n] [get_bd_pins xlconcat_1/In1]
  connect_bd_net -net advanced_io_wizard_0_txd_p [get_bd_pins advanced_io_wizard_0/txd_p] [get_bd_pins xlconcat_0/In1]
  connect_bd_net -net axis_vio_0_probe_out0 [get_bd_pins bank0_pll_rst_pll] [get_bd_pins advanced_io_wizard_0/bank0_pll_rst_pll] [get_bd_pins advanced_io_wizard_0/rst]
  connect_bd_net -net bufg_gt_0_usrclk [get_bd_pins link_in_clk] [get_bd_pins width_converter_1/link_in_clk] [get_bd_pins width_converter_2/link_in_clk] [get_bd_pins width_converter_3/link_in_clk] [get_bd_pins width_converter_4/link_in_clk]
  connect_bd_net -net clk_wizard_1_clk_140 [get_bd_pins bank0_pll_clkin] [get_bd_pins advanced_io_wizard_0/bank0_pll_clkin]
  connect_bd_net -net valid_1 [get_bd_pins valid] [get_bd_pins width_converter_4/link_in_tvalid]
  connect_bd_net -net versal_cips_0_pl0_ref_clk [get_bd_pins s_axis_video_aclk] [get_bd_pins advanced_io_wizard_0/ctrl_clk]
  connect_bd_net -net width_converter_1_out_data [get_bd_pins width_converter_1/out_data] [get_bd_pins xlconcat_4/In0]
  connect_bd_net -net width_converter_2_out_data [get_bd_pins width_converter_2/out_data] [get_bd_pins xlconcat_4/In1]
  connect_bd_net -net width_converter_3_out_data [get_bd_pins width_converter_3/out_data] [get_bd_pins xlconcat_4/In2]
  set_property HDL_ATTRIBUTE.DEBUG {true} [get_bd_nets width_converter_3_out_data]
  connect_bd_net -net width_converter_4_out_data [get_bd_pins width_converter_4/out_data] [get_bd_pins advanced_io_wizard_0/data_from_fabric_txc]
  set_property HDL_ATTRIBUTE.DEBUG {true} [get_bd_nets width_converter_4_out_data]
  connect_bd_net -net xlconcat_0_dout [get_bd_pins xlconcat_0/dout] [get_bd_pins TMDS_P]
  connect_bd_net -net xlconcat_1_dout [get_bd_pins xlconcat_1/dout] [get_bd_pins TMDS_N]
  connect_bd_net -net xlconcat_4_dout [get_bd_pins xlconcat_4/dout] [get_bd_pins advanced_io_wizard_0/data_from_fabric_txd]
  connect_bd_net -net xlconstant_0_dout [get_bd_pins xlconstant_0/dout] [get_bd_pins advanced_io_wizard_0/t_txc] [get_bd_pins advanced_io_wizard_0/t_txd]
  connect_bd_net -net xlconstant_7_dout [get_bd_pins clock_pattern/dout] [get_bd_pins width_converter_4/link_in_tdata]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: platform
proc create_hier_cell_platform { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_platform() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 s_axi

  create_bd_intf_pin -mode Master -vlnv xilinx.com:interface:aximm_rtl:1.0 M00_AXI

  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S00_AXI


  # Create pins
  create_bd_pin -dir I -type clk aclk
  create_bd_pin -dir I -type rst C2C_RST
  create_bd_pin -dir O irq
  create_bd_pin -dir I -type rst ext_reset_in

  # Create instance: axi_intc_parent, and set properties
  set axi_intc_parent [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_intc axi_intc_parent ]
  set_property CONFIG.C_IRQ_CONNECTION {1} $axi_intc_parent

  # Create instance: clk_wizard_0, and set properties
  set clk_wizard_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wizard clk_wizard_0 ]
  set_property -dict [list \
    CONFIG.CLKOUT_DRIVES {BUFG,BUFG,BUFG,BUFG,BUFG,BUFG,BUFG} \
    CONFIG.CLKOUT_DYN_PS {None,None,None,None,None,None,None} \
    CONFIG.CLKOUT_GROUPING {Auto,Auto,Auto,Auto,Auto,Auto,Auto} \
    CONFIG.CLKOUT_MATCHED_ROUTING {false,false,false,false,false,false,false} \
    CONFIG.CLKOUT_PORT {clk_out1,clk_out2,clk_out3,clk_out4,clk_out5,clk_out6,clk_out7} \
    CONFIG.CLKOUT_REQUESTED_DUTY_CYCLE {50.000,50.000,50.000,50.000,50.000,50.000,50.000} \
    CONFIG.CLKOUT_REQUESTED_OUT_FREQUENCY {100.000,150.000,200.000,250.000,300.000,100.000,100.000} \
    CONFIG.CLKOUT_REQUESTED_PHASE {0.000,0.000,0.000,0.000,0.000,0.000,0.000} \
    CONFIG.CLKOUT_USED {true,true,true,true,true,false,false} \
    CONFIG.RESET_TYPE {ACTIVE_LOW} \
    CONFIG.USE_LOCKED {true} \
    CONFIG.USE_RESET {true} \
  ] $clk_wizard_0


  # Create instance: pfm_in, and set properties
  set pfm_in [ create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect pfm_in ]
  set_property CONFIG.NUM_SI {1} $pfm_in


  # Create instance: proc_sys_reset_0, and set properties
  set proc_sys_reset_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset proc_sys_reset_0 ]

  # Create instance: fpm2, and set properties
  set fpm2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect fpm2 ]
  set_property CONFIG.NUM_SI {1} $fpm2


  # Create instance: proc_sys_reset_1, and set properties
  set proc_sys_reset_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset proc_sys_reset_1 ]

  # Create instance: dummy_slave_0, and set properties
  set dummy_slave_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_vip dummy_slave_0 ]
  set_property CONFIG.INTERFACE_MODE {SLAVE} $dummy_slave_0


  # Create instance: proc_sys_reset_3, and set properties
  set proc_sys_reset_3 [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset proc_sys_reset_3 ]

  # Create instance: proc_sys_reset_4, and set properties
  set proc_sys_reset_4 [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset proc_sys_reset_4 ]

  # Create instance: proc_sys_reset_5, and set properties
  set proc_sys_reset_5 [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset proc_sys_reset_5 ]

  # Create instance: dummy_master, and set properties
  set dummy_master [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_vip dummy_master ]
  set_property -dict [list \
    CONFIG.ADDR_WIDTH {64} \
    CONFIG.ARUSER_WIDTH {0} \
    CONFIG.AWUSER_WIDTH {0} \
    CONFIG.BUSER_WIDTH {0} \
    CONFIG.DATA_WIDTH {32} \
    CONFIG.HAS_BRESP {1} \
    CONFIG.HAS_BURST {1} \
    CONFIG.HAS_CACHE {1} \
    CONFIG.HAS_LOCK {1} \
    CONFIG.HAS_PROT {1} \
    CONFIG.HAS_QOS {1} \
    CONFIG.HAS_REGION {1} \
    CONFIG.HAS_RRESP {1} \
    CONFIG.HAS_WSTRB {1} \
    CONFIG.ID_WIDTH {0} \
    CONFIG.INTERFACE_MODE {MASTER} \
    CONFIG.PROTOCOL {AXI4} \
    CONFIG.READ_WRITE_MODE {READ_WRITE} \
    CONFIG.RUSER_WIDTH {0} \
    CONFIG.SUPPORTS_NARROW {1} \
    CONFIG.WUSER_WIDTH {0} \
  ] $dummy_master


  # Create interface connections
  connect_bd_intf_net -intf_net dummy_master_M_AXI [get_bd_intf_pins dummy_master/M_AXI] [get_bd_intf_pins pfm_in/S00_AXI]
  connect_bd_intf_net -intf_net fpm2_M00_AXI [get_bd_intf_pins fpm2/M00_AXI] [get_bd_intf_pins dummy_slave_0/S_AXI]
  connect_bd_intf_net -intf_net pfm_in_M00_AXI [get_bd_intf_pins M00_AXI] [get_bd_intf_pins pfm_in/M00_AXI]
  connect_bd_intf_net -intf_net smartconnect_0_M09_AXI [get_bd_intf_pins s_axi] [get_bd_intf_pins axi_intc_parent/s_axi]
  connect_bd_intf_net -intf_net smartconnect_0_M10_AXI [get_bd_intf_pins S00_AXI] [get_bd_intf_pins fpm2/S00_AXI]

  # Create port connections
  connect_bd_net -net axi_intc_parent_irq [get_bd_pins axi_intc_parent/irq] [get_bd_pins irq]
  connect_bd_net -net clk_wizard_0_clk_out1 [get_bd_pins clk_wizard_0/clk_out1] [get_bd_pins proc_sys_reset_0/slowest_sync_clk]
  connect_bd_net -net clk_wizard_0_clk_out2 [get_bd_pins clk_wizard_0/clk_out2] [get_bd_pins proc_sys_reset_1/slowest_sync_clk]
  connect_bd_net -net clk_wizard_0_clk_out3 [get_bd_pins clk_wizard_0/clk_out3] [get_bd_pins proc_sys_reset_5/slowest_sync_clk]
  connect_bd_net -net clk_wizard_0_clk_out4 [get_bd_pins clk_wizard_0/clk_out4] [get_bd_pins proc_sys_reset_4/slowest_sync_clk]
  connect_bd_net -net clk_wizard_0_clk_out5 [get_bd_pins clk_wizard_0/clk_out5] [get_bd_pins proc_sys_reset_3/slowest_sync_clk]
  connect_bd_net -net clk_wizard_0_locked [get_bd_pins clk_wizard_0/locked] [get_bd_pins proc_sys_reset_0/dcm_locked] [get_bd_pins proc_sys_reset_1/dcm_locked] [get_bd_pins proc_sys_reset_5/dcm_locked] [get_bd_pins proc_sys_reset_4/dcm_locked] [get_bd_pins proc_sys_reset_3/dcm_locked]
  connect_bd_net -net rst_versal_cips_0_299M_interconnect_aresetn [get_bd_pins C2C_RST] [get_bd_pins fpm2/aresetn] [get_bd_pins dummy_slave_0/aresetn] [get_bd_pins dummy_master/aresetn] [get_bd_pins pfm_in/aresetn] [get_bd_pins axi_intc_parent/s_axi_aresetn]
  connect_bd_net -net versal_cips_0_pl0_ref_clk [get_bd_pins aclk] [get_bd_pins fpm2/aclk] [get_bd_pins dummy_slave_0/aclk] [get_bd_pins dummy_master/aclk] [get_bd_pins clk_wizard_0/clk_in1] [get_bd_pins pfm_in/aclk] [get_bd_pins axi_intc_parent/s_axi_aclk]
  connect_bd_net -net versal_cips_0_pl0_resetn [get_bd_pins ext_reset_in] [get_bd_pins proc_sys_reset_0/ext_reset_in] [get_bd_pins proc_sys_reset_1/ext_reset_in] [get_bd_pins proc_sys_reset_3/ext_reset_in] [get_bd_pins proc_sys_reset_5/ext_reset_in] [get_bd_pins proc_sys_reset_4/ext_reset_in] [get_bd_pins clk_wizard_0/resetn]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: hdmi
if { $hdmi_en == 1 } {
  proc create_hier_cell_hdmi { parentCell nameHier } {

    variable script_folder

    if { $parentCell eq "" || $nameHier eq "" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_hdmi() - Empty argument(s)!"}
      return
    }

    # Get object for parentCell
    set parentObj [get_bd_cells $parentCell]
    if { $parentObj == "" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
      return
    }

    # Make sure parentObj is hier blk
    set parentType [get_property TYPE $parentObj]
    if { $parentType ne "hier" } {
      catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
      return
    }

    # Save current instance; Restore later
    set oldCurInst [current_bd_instance .]

    # Set parent object as current
    current_bd_instance $parentObj

    # Create cell and set as current instance
    set hier_obj [create_bd_cell -type hier $nameHier]
    current_bd_instance $hier_obj

    # Create interface pins
    create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI_CPU_IN

    create_bd_intf_pin -mode Master -vlnv xilinx.com:interface:iic_rtl:1.0 DDC_OUT

    create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 s_axi_lite

    create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI

    create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 s_axi_CTRL

    create_bd_intf_pin -mode Master -vlnv xilinx.com:interface:aximm_rtl:1.0 m_axi_mm_video


    # Create pins
    create_bd_pin -dir O -from 3 -to 0 TMDS_P
    create_bd_pin -dir I -type clk s_axis_video_aclk
    create_bd_pin -dir O -from 3 -to 0 TMDS_N
    create_bd_pin -dir I HPD
    create_bd_pin -dir I -type rst s_axi_aresetn
    create_bd_pin -dir O -type intr irq
    create_bd_pin -dir O -type intr interrupt

    # Create instance: v_hdmi_txss1_0, and set properties
    set v_hdmi_txss1_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:v_hdmi_txss1 v_hdmi_txss1_0 ]
    set_property -dict [list \
      CONFIG.C_INPUT_PIXELS_PER_CLOCK {4} \
      CONFIG.C_MAX_FRL_RATE {4} \
    ] $v_hdmi_txss1_0


    # Create instance: clk_wizard_1, and set properties
    set clk_wizard_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wizard clk_wizard_1 ]
    set_property -dict [list \
      CONFIG.CLKOUT_DRIVES {No_buffer,BUFG,BUFG,BUFG,BUFG,BUFG,BUFG} \
      CONFIG.CLKOUT_DYN_PS {None,None,None,None,None,None,None} \
      CONFIG.CLKOUT_GROUPING {Auto,Auto,Auto,Auto,Auto,Auto,Auto} \
      CONFIG.CLKOUT_MATCHED_ROUTING {false,false,false,false,false,false,false} \
      CONFIG.CLKOUT_PORT {clk_pix_div_4,clk_140,clk_frl,clk_out4,clk_out5,clk_out6,clk_out7} \
      CONFIG.CLKOUT_REQUESTED_DUTY_CYCLE {50.000,50.000,50.000,50.000,50.000,50.000,50.000} \
      CONFIG.CLKOUT_REQUESTED_OUT_FREQUENCY {38.5,140,325,100.000,100.000,100.000,100.000} \
      CONFIG.CLKOUT_REQUESTED_PHASE {0.000,0.000,0.000,0.000,0.000,0.000,0.000} \
      CONFIG.CLKOUT_USED {true,true,true,false,false,false,false} \
      CONFIG.ENABLE_CLOCK_MONITOR {false} \
      CONFIG.PRIMITIVE_TYPE {MMCM} \
      CONFIG.USE_DYN_RECONFIG {true} \
    ] $clk_wizard_1


    # Create instance: axi_gpio_0, and set properties
    set axi_gpio_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio axi_gpio_0 ]
    set_property CONFIG.C_GPIO_WIDTH {2} $axi_gpio_0


    # Create instance: xlslice_1, and set properties
    set xlslice_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice xlslice_1 ]
    set_property -dict [list \
      CONFIG.DIN_FROM {1} \
      CONFIG.DIN_TO {1} \
      CONFIG.DIN_WIDTH {2} \
    ] $xlslice_1


    # Create instance: xlconstant_1, and set properties
    set xlconstant_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant xlconstant_1 ]

    # Create instance: v_mix_0, and set properties
    set v_mix_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:v_mix v_mix_0 ]
    set_property -dict [list \
      CONFIG.AXIMM_ADDR_WIDTH {64} \
      CONFIG.ENABLE_CSC_COEFFICIENT_REGISTERS {0} \
      CONFIG.LAYER1_ALPHA {true} \
      CONFIG.LAYER1_VIDEO_FORMAT {29} \
      CONFIG.MAX_COLS {2400} \
      CONFIG.MAX_ROWS {1500} \
      CONFIG.NR_LAYERS {2} \
      CONFIG.SAMPLES_PER_CLOCK {4} \
    ] $v_mix_0


    # Create instance: axis_vio_0, and set properties
    set axis_vio_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_vio axis_vio_0 ]
    set_property -dict [list \
      CONFIG.C_NUM_PROBE_IN {4} \
      CONFIG.C_PROBE_IN4_WIDTH {1} \
      CONFIG.C_PROBE_IN5_WIDTH {1} \
    ] $axis_vio_0


    # Create instance: xlconstant_2, and set properties
    set xlconstant_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant xlconstant_2 ]
    set_property -dict [list \
      CONFIG.CONST_VAL {0} \
      CONFIG.CONST_WIDTH {96} \
    ] $xlconstant_2


    # Create instance: xlconstant_3, and set properties
    set xlconstant_3 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant xlconstant_3 ]
    set_property CONFIG.CONST_VAL {0} $xlconstant_3


    # Create instance: xlconcat_2, and set properties
    set xlconcat_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat xlconcat_2 ]
    set_property CONFIG.NUM_PORTS {1} $xlconcat_2


    # Create instance: xlconstant_4, and set properties
    set xlconstant_4 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant xlconstant_4 ]
    set_property -dict [list \
      CONFIG.CONST_VAL {0} \
      CONFIG.CONST_WIDTH {32} \
    ] $xlconstant_4


    # Create instance: xlconstant_6, and set properties
    set xlconstant_6 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant xlconstant_6 ]

    # Create instance: xlconcat_3, and set properties
    set xlconcat_3 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat xlconcat_3 ]
    set_property CONFIG.NUM_PORTS {3} $xlconcat_3


    # Create instance: xlconstant_5, and set properties
    set xlconstant_5 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant xlconstant_5 ]
    set_property -dict [list \
      CONFIG.CONST_VAL {0} \
      CONFIG.CONST_WIDTH {6} \
    ] $xlconstant_5


    # Create instance: xlslice_2, and set properties
    set xlslice_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice xlslice_2 ]
    set_property -dict [list \
      CONFIG.DIN_FROM {0} \
      CONFIG.DIN_TO {0} \
      CONFIG.DIN_WIDTH {2} \
    ] $xlslice_2


    # Create instance: phy
    create_hier_cell_phy $hier_obj phy

    # Create interface connections
    connect_bd_intf_net -intf_net Conn2 [get_bd_intf_pins v_hdmi_txss1_0/DDC_OUT] [get_bd_intf_pins DDC_OUT]
    connect_bd_intf_net -intf_net Conn3 [get_bd_intf_pins clk_wizard_1/s_axi_lite] [get_bd_intf_pins s_axi_lite]
    connect_bd_intf_net -intf_net Conn4 [get_bd_intf_pins axi_gpio_0/S_AXI] [get_bd_intf_pins S_AXI]
    connect_bd_intf_net -intf_net s_axi_CTRL1_1 [get_bd_intf_pins s_axi_CTRL] [get_bd_intf_pins v_mix_0/s_axi_CTRL]
    connect_bd_intf_net -intf_net smartconnect_0_M06_AXI [get_bd_intf_pins S_AXI_CPU_IN] [get_bd_intf_pins v_hdmi_txss1_0/S_AXI_CPU_IN]
    connect_bd_intf_net -intf_net v_hdmi_txss1_0_LINK_DATA0_OUT [get_bd_intf_pins phy/link_in] [get_bd_intf_pins v_hdmi_txss1_0/LINK_DATA0_OUT]
    connect_bd_intf_net -intf_net v_hdmi_txss1_0_LINK_DATA1_OUT [get_bd_intf_pins v_hdmi_txss1_0/LINK_DATA1_OUT] [get_bd_intf_pins phy/link_in1]
    connect_bd_intf_net -intf_net v_hdmi_txss1_0_LINK_DATA2_OUT [get_bd_intf_pins v_hdmi_txss1_0/LINK_DATA2_OUT] [get_bd_intf_pins phy/link_in2]
    set_property HDL_ATTRIBUTE.DEBUG {true} [get_bd_intf_nets v_hdmi_txss1_0_LINK_DATA2_OUT]
    connect_bd_intf_net -intf_net v_mix_0_m_axi_mm_video1 [get_bd_intf_pins m_axi_mm_video] [get_bd_intf_pins v_mix_0/m_axi_mm_video1]
    connect_bd_intf_net -intf_net v_mix_0_m_axis_video [get_bd_intf_pins v_mix_0/m_axis_video] [get_bd_intf_pins v_hdmi_txss1_0/VIDEO_IN]

    # Create port connections
    connect_bd_net -net HPD_1 [get_bd_pins HPD] [get_bd_pins v_hdmi_txss1_0/hpd]
    connect_bd_net -net axi_gpio_0_gpio_io_o [get_bd_pins axi_gpio_0/gpio_io_o] [get_bd_pins xlslice_1/Din] [get_bd_pins xlslice_2/Din]
    connect_bd_net -net axis_vio_0_probe_out0 [get_bd_pins axis_vio_0/probe_out0] [get_bd_pins phy/bank0_pll_rst_pll]
    connect_bd_net -net bufg_gt_0_usrclk [get_bd_pins xlconcat_2/dout] [get_bd_pins v_hdmi_txss1_0/link_clk] [get_bd_pins v_hdmi_txss1_0/video_clk] [get_bd_pins phy/link_in_clk]
    connect_bd_net -net clk_wizard_1_clk_140 [get_bd_pins clk_wizard_1/clk_140] [get_bd_pins phy/bank0_pll_clkin]
    connect_bd_net -net clk_wizard_1_clk_frl [get_bd_pins clk_wizard_1/clk_frl] [get_bd_pins v_hdmi_txss1_0/frl_clk]
    connect_bd_net -net clk_wizard_1_clk_pix_div_4 [get_bd_pins clk_wizard_1/clk_pix_div_4] [get_bd_pins xlconcat_2/In0]
    connect_bd_net -net s_axi_aresetn_1 [get_bd_pins s_axi_aresetn] [get_bd_pins axi_gpio_0/s_axi_aresetn] [get_bd_pins clk_wizard_1/s_axi_aresetn] [get_bd_pins v_hdmi_txss1_0/s_axi_cpu_aresetn] [get_bd_pins v_hdmi_txss1_0/s_axis_video_aresetn]
    connect_bd_net -net v_hdmi_txss1_0_irq [get_bd_pins v_hdmi_txss1_0/irq] [get_bd_pins irq]
    connect_bd_net -net v_mix_0_interrupt [get_bd_pins v_mix_0/interrupt] [get_bd_pins interrupt]
    connect_bd_net -net valid_1 [get_bd_pins v_hdmi_txss1_0/LINK_DATA3_OUT_tvalid] [get_bd_pins phy/valid]
    connect_bd_net -net versal_cips_0_pl0_ref_clk [get_bd_pins s_axis_video_aclk] [get_bd_pins clk_wizard_1/s_axi_aclk] [get_bd_pins clk_wizard_1/clk_in1] [get_bd_pins v_hdmi_txss1_0/s_axi_cpu_aclk] [get_bd_pins v_hdmi_txss1_0/s_axis_video_aclk] [get_bd_pins axi_gpio_0/s_axi_aclk] [get_bd_pins v_mix_0/ap_clk] [get_bd_pins axis_vio_0/clk] [get_bd_pins phy/s_axis_video_aclk]
    connect_bd_net -net xlconcat_0_dout [get_bd_pins phy/TMDS_P] [get_bd_pins TMDS_P]
    connect_bd_net -net xlconcat_1_dout [get_bd_pins phy/TMDS_N] [get_bd_pins TMDS_N]
    connect_bd_net -net xlconcat_3_dout [get_bd_pins xlconcat_3/dout] [get_bd_pins v_hdmi_txss1_0/SB_STATUS_IN_tdata]
    connect_bd_net -net xlconstant_1_dout [get_bd_pins xlconstant_1/dout] [get_bd_pins v_hdmi_txss1_0/video_cke_in]
    connect_bd_net -net xlconstant_2_dout [get_bd_pins xlconstant_2/dout] [get_bd_pins v_mix_0/s_axis_video_TDATA] [get_bd_pins v_mix_0/s_axis_video_TVALID]
    connect_bd_net -net xlconstant_3_dout [get_bd_pins xlconstant_3/dout] [get_bd_pins v_hdmi_txss1_0/fid]
    connect_bd_net -net xlconstant_4_dout [get_bd_pins xlconstant_4/dout] [get_bd_pins v_hdmi_txss1_0/AUDIO_IN_tdata] [get_bd_pins v_hdmi_txss1_0/AUDIO_IN_tvalid] [get_bd_pins v_hdmi_txss1_0/AUDIO_IN_tid] [get_bd_pins v_hdmi_txss1_0/acr_cts] [get_bd_pins v_hdmi_txss1_0/acr_n] [get_bd_pins v_hdmi_txss1_0/acr_valid] [get_bd_pins v_hdmi_txss1_0/s_axis_audio_aresetn] [get_bd_pins v_hdmi_txss1_0/s_axis_audio_aclk]
    connect_bd_net -net xlconstant_5_dout [get_bd_pins xlconstant_5/dout] [get_bd_pins xlconcat_3/In2]
    connect_bd_net -net xlconstant_6_dout [get_bd_pins xlconstant_6/dout] [get_bd_pins v_hdmi_txss1_0/SB_STATUS_IN_tvalid]
    connect_bd_net -net xlslice_1_Dout [get_bd_pins xlslice_1/Dout] [get_bd_pins v_mix_0/ap_rst_n]
    connect_bd_net -net xlslice_2_Dout [get_bd_pins xlslice_2/Dout] [get_bd_pins xlconcat_3/In0] [get_bd_pins xlconcat_3/In1]

    # Restore current instance
    current_bd_instance $oldCurInst
  }
}

# Hierarchical cell: cruvi_1
proc create_hier_cell_cruvi_1 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_cruvi_1() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI

  create_bd_intf_pin -mode Master -vlnv xilinx.com:interface:iic_rtl:1.0 C_LS1_IIC

  create_bd_intf_pin -mode Master -vlnv xilinx.com:interface:gpio_rtl:1.0 C_LS1


  # Create pins
  create_bd_pin -dir I -type clk s_axi_aclk
  create_bd_pin -dir I -type rst s_axi_aresetn
  create_bd_pin -dir O -type intr iic2intc_irpt
  create_bd_pin -dir I -type rst aresetn

  # Create instance: axi_gpio_0, and set properties
  set axi_gpio_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio axi_gpio_0 ]
  set_property CONFIG.C_GPIO_WIDTH {8} $axi_gpio_0


  # Create instance: axi_gpio_3, and set properties
  set axi_gpio_3 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio axi_gpio_3 ]
  set_property CONFIG.C_GPIO_WIDTH {12} $axi_gpio_3


  # Create instance: axi_iic_0, and set properties
  set axi_iic_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_iic axi_iic_0 ]

  # Create instance: smartconnect_0, and set properties
  set smartconnect_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect smartconnect_0 ]
  set_property -dict [list \
    CONFIG.NUM_MI {3} \
    CONFIG.NUM_SI {1} \
  ] $smartconnect_0


  # Create interface connections
  connect_bd_intf_net -intf_net S_AXI_1 [get_bd_intf_pins S_AXI] [get_bd_intf_pins smartconnect_0/S00_AXI]
  connect_bd_intf_net -intf_net axi_gpio_0_GPIO [get_bd_intf_pins C_LS1] [get_bd_intf_pins axi_gpio_0/GPIO]
  connect_bd_intf_net -intf_net axi_iic_0_IIC1 [get_bd_intf_pins C_LS1_IIC] [get_bd_intf_pins axi_iic_0/IIC]
  connect_bd_intf_net -intf_net smartconnect_0_M00_AXI [get_bd_intf_pins axi_iic_0/S_AXI] [get_bd_intf_pins smartconnect_0/M00_AXI]
  connect_bd_intf_net -intf_net smartconnect_0_M01_AXI [get_bd_intf_pins axi_gpio_3/S_AXI] [get_bd_intf_pins smartconnect_0/M01_AXI]
  connect_bd_intf_net -intf_net smartconnect_0_M02_AXI [get_bd_intf_pins axi_gpio_0/S_AXI] [get_bd_intf_pins smartconnect_0/M02_AXI]

  # Create port connections
  connect_bd_net -net aresetn_1 [get_bd_pins aresetn] [get_bd_pins smartconnect_0/aresetn]
  connect_bd_net -net axi_iic_0_iic2intc_irpt1 [get_bd_pins axi_iic_0/iic2intc_irpt] [get_bd_pins iic2intc_irpt]
  connect_bd_net -net rst_versal_cips_0_299M_peripheral_aresetn [get_bd_pins s_axi_aresetn] [get_bd_pins axi_gpio_0/s_axi_aresetn] [get_bd_pins axi_gpio_3/s_axi_aresetn] [get_bd_pins axi_iic_0/s_axi_aresetn]
  connect_bd_net -net versal_cips_0_pl0_ref_clk [get_bd_pins s_axi_aclk] [get_bd_pins axi_gpio_0/s_axi_aclk] [get_bd_pins axi_gpio_3/s_axi_aclk] [get_bd_pins axi_iic_0/s_axi_aclk] [get_bd_pins smartconnect_0/aclk]

  # Restore current instance
  current_bd_instance $oldCurInst
}

# Hierarchical cell: cruvi_2
proc create_hier_cell_cruvi_2 { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_cruvi_2() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI

  create_bd_intf_pin -mode Master -vlnv xilinx.com:interface:gpio_rtl:1.0 C_LS2

  create_bd_intf_pin -mode Master -vlnv xilinx.com:interface:iic_rtl:1.0 C_LS2_IIC1


  # Create pins
  create_bd_pin -dir IO -from 7 -to 0 C_HS2_P
  create_bd_pin -dir IO -from 7 -to 0 C_HS2_N
  create_bd_pin -dir I -type clk s_axi_aclk
  create_bd_pin -dir I -type rst s_axi_aresetn
  create_bd_pin -dir O -type intr iic2intc_irpt
  create_bd_pin -dir I -type rst aresetn

  # Create instance: axi_gpio_1, and set properties
  set axi_gpio_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio axi_gpio_1 ]
  set_property CONFIG.C_GPIO_WIDTH {8} $axi_gpio_1


  # Create instance: axi_gpio_4, and set properties
  set axi_gpio_4 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio axi_gpio_4 ]
  set_property CONFIG.C_GPIO_WIDTH {8} $axi_gpio_4


  # Create instance: axi_iic_1, and set properties
  set axi_iic_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_iic axi_iic_1 ]

  # Create instance: util_ds_buf_1, and set properties
  set util_ds_buf_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf util_ds_buf_1 ]
  set_property -dict [list \
    CONFIG.C_BUF_TYPE {IOBUFDS} \
    CONFIG.C_SIZE {8} \
  ] $util_ds_buf_1


  # Create instance: smartconnect_0, and set properties
  set smartconnect_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect smartconnect_0 ]
  set_property -dict [list \
    CONFIG.NUM_MI {3} \
    CONFIG.NUM_SI {1} \
  ] $smartconnect_0


  # Create interface connections
  connect_bd_intf_net -intf_net S_AXI_1 [get_bd_intf_pins S_AXI] [get_bd_intf_pins smartconnect_0/S00_AXI]
  connect_bd_intf_net -intf_net axi_gpio_1_GPIO [get_bd_intf_pins C_LS2] [get_bd_intf_pins axi_gpio_1/GPIO]
  connect_bd_intf_net -intf_net axi_iic_1_IIC [get_bd_intf_pins C_LS2_IIC1] [get_bd_intf_pins axi_iic_1/IIC]
  connect_bd_intf_net -intf_net smartconnect_0_M00_AXI [get_bd_intf_pins smartconnect_0/M00_AXI] [get_bd_intf_pins axi_gpio_4/S_AXI]
  connect_bd_intf_net -intf_net smartconnect_0_M01_AXI [get_bd_intf_pins smartconnect_0/M01_AXI] [get_bd_intf_pins axi_gpio_1/S_AXI]
  connect_bd_intf_net -intf_net smartconnect_0_M02_AXI [get_bd_intf_pins smartconnect_0/M02_AXI] [get_bd_intf_pins axi_iic_1/S_AXI]

  # Create port connections
  connect_bd_net -net Net2 [get_bd_pins C_HS2_P] [get_bd_pins util_ds_buf_1/IOBUF_DS_P]
  connect_bd_net -net Net3 [get_bd_pins C_HS2_N] [get_bd_pins util_ds_buf_1/IOBUF_DS_N]
  connect_bd_net -net aresetn_1 [get_bd_pins aresetn] [get_bd_pins smartconnect_0/aresetn]
  connect_bd_net -net axi_gpio_2_gpio_io_o_1 [get_bd_pins axi_gpio_4/gpio_io_o] [get_bd_pins util_ds_buf_1/IOBUF_IO_I]
  connect_bd_net -net axi_gpio_2_gpio_io_t_1 [get_bd_pins axi_gpio_4/gpio_io_t] [get_bd_pins util_ds_buf_1/IOBUF_IO_T]
  connect_bd_net -net cruvi_hs1_iic2intc_irpt [get_bd_pins axi_iic_1/iic2intc_irpt] [get_bd_pins iic2intc_irpt]
  connect_bd_net -net rst_versal_cips_0_299M_peripheral_aresetn [get_bd_pins s_axi_aresetn] [get_bd_pins axi_gpio_1/s_axi_aresetn] [get_bd_pins axi_gpio_4/s_axi_aresetn] [get_bd_pins axi_iic_1/s_axi_aresetn]
  connect_bd_net -net util_ds_buf_0_IOBUF_IO_O_1 [get_bd_pins util_ds_buf_1/IOBUF_IO_O] [get_bd_pins axi_gpio_4/gpio_io_i]
  connect_bd_net -net versal_cips_0_pl0_ref_clk [get_bd_pins s_axi_aclk] [get_bd_pins axi_gpio_1/s_axi_aclk] [get_bd_pins axi_gpio_4/s_axi_aclk] [get_bd_pins axi_iic_1/s_axi_aclk] [get_bd_pins smartconnect_0/aclk]

  # Restore current instance
  current_bd_instance $oldCurInst
}


# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name
  variable hdmi_en

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports
  set CH0_DDR4_0_0 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:ddr4_rtl:1.0 CH0_DDR4_0_0 ]

  set CSI [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:iic_rtl:1.0 CSI ]

  set CSI_GPIO [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:gpio_rtl:1.0 CSI_GPIO ]

  set C_LS1 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:gpio_rtl:1.0 C_LS1 ]

  set C_LS2 [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:gpio_rtl:1.0 C_LS2 ]

  set sys_clk0_0 [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_clock_rtl:1.0 sys_clk0_0 ]
  set_property -dict [ list \
   CONFIG.FREQ_HZ {200000000} \
   ] $sys_clk0_0

  set USR [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:gpio_rtl:1.0 USR ]

  set csi_cam1 [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:mipi_phy_rtl:1.0 csi_cam1 ]


  # Create ports
  set C_HS2_P [ create_bd_port -dir IO -from 7 -to 0 C_HS2_P ]
  set C_HS2_N [ create_bd_port -dir IO -from 7 -to 0 C_HS2_N ]
  set A_IIC_SDA_I [ create_bd_port -dir I A_IIC_SDA_I ]
  set A_IIC_SDA_O [ create_bd_port -dir O A_IIC_SDA_O ]
  set A_IIC_SCL_O [ create_bd_port -dir O A_IIC_SCL_O ]
  set C2C_RX [ create_bd_port -dir I -from 8 -to 0 C2C_RX ]
  set C2C_TX [ create_bd_port -dir O -from 8 -to 0 C2C_TX ]
  set C2C_RX_CLK [ create_bd_port -dir I -type clk -freq_hz 40000000 C2C_RX_CLK ]
  set C2C_TX_CLK [ create_bd_port -dir O -type clk C2C_TX_CLK ]
  set C2C_RST [ create_bd_port -dir O -from 0 -to 0 C2C_RST ]

  if { $hdmi_en == 1 } {
    set HPD [ create_bd_port -dir I HPD ]
    set TMDS_P [ create_bd_port -dir O -from 3 -to 0 TMDS_P ]
    set TMDS_N [ create_bd_port -dir O -from 3 -to 0 TMDS_N ]
    set DDC_SCL_O [ create_bd_port -dir O DDC_SCL_O ]
    set DDC_SDA_O [ create_bd_port -dir O DDC_SDA_O ]
    set DDC_SDA_I [ create_bd_port -dir I DDC_SDA_I ]
  }


  # Create instance: iic_to_3wire_0, and set properties
  set iic_to_3wire_0 [ create_bd_cell -type ip -vlnv trenz.biz:user:iic_to_3wire iic_to_3wire_0 ]
  set_property CONFIG.C_MODE {0} $iic_to_3wire_0


  # Create instance: cruvi_2
  create_hier_cell_cruvi_2 [current_bd_instance .] cruvi_2

  # Create instance: cruvi_1
  create_hier_cell_cruvi_1 [current_bd_instance .] cruvi_1

  # Create instance: axi_chip2chip_0, and set properties
  set axi_chip2chip_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_chip2chip axi_chip2chip_0 ]
  set_property CONFIG.C_COMMON_CLK {0} $axi_chip2chip_0


  # Create instance: axi_gpio_2, and set properties
  set axi_gpio_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio axi_gpio_2 ]
  set_property CONFIG.C_GPIO_WIDTH {2} $axi_gpio_2


  # Create instance: axi_noc_0, and set properties
  set axi_noc_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_noc axi_noc_0 ]
  set_property -dict [list \
    CONFIG.CH0_DDR4_0_BOARD_INTERFACE {ddr4_bank0} \
    CONFIG.MC_BOARD_INTRF_EN {true} \
    CONFIG.MC_CASLATENCY {22} \
    CONFIG.MC_CASWRITELATENCY {16} \
    CONFIG.MC_CHAN_REGION0 {DDR_LOW0} \
    CONFIG.MC_CHAN_REGION1 {DDR_LOW1} \
    CONFIG.MC_F1_TFAW {30000} \
    CONFIG.MC_F1_TFAWMIN {30000} \
    CONFIG.MC_F1_TRCD {13750} \
    CONFIG.MC_F1_TRCDMIN {13750} \
    CONFIG.MC_F1_TRRD_L {11} \
    CONFIG.MC_F1_TRRD_L_MIN {11} \
    CONFIG.MC_F1_TRRD_S {9} \
    CONFIG.MC_F1_TRRD_S_MIN {9} \
    CONFIG.MC_IP_TIMEPERIOD1 {625} \
    CONFIG.MC_PRE_DEF_ADDR_MAP_SEL {ROW_BANK_COLUMN_BGO} \
    CONFIG.MC_TFAW {30000} \
    CONFIG.MC_TFAWMIN {30000} \
    CONFIG.MC_TRC {45750} \
    CONFIG.MC_TRCD {13750} \
    CONFIG.MC_TRCDMIN {13750} \
    CONFIG.MC_TRCMIN {45750} \
    CONFIG.MC_TRFC {550000} \
    CONFIG.MC_TRFCMIN {550000} \
    CONFIG.MC_TRP {13750} \
    CONFIG.MC_TRPMIN {13750} \
    CONFIG.MC_TRRD_L {11} \
    CONFIG.MC_TRRD_L_MIN {11} \
    CONFIG.MC_TRRD_S {9} \
    CONFIG.MC_TRRD_S_MIN {9} \
    CONFIG.MC_TXPR {896} \
    CONFIG.MC_USER_DEFINED_ADDRESS_MAP {17RA-2BA-1BG-10CA} \
    CONFIG.MC_XPLL_CLKOUT1_PERIOD {1250} \
    CONFIG.NUM_CLKS {8} \
    CONFIG.NUM_MC {1} \
    CONFIG.NUM_MCP {4} \
    CONFIG.NUM_MI {1} \
    CONFIG.NUM_SI {8} \
    CONFIG.sys_clk0_BOARD_INTERFACE {ddr4_bank0_sys_clk} \
  ] $axi_noc_0

  if { $hdmi_en == 1 } {
    set_property -dict [list \
      CONFIG.NUM_SI {8} \
    ] $axi_noc_0
  } else {
    set_property -dict [list \
      CONFIG.NUM_SI {7} \
    ] $axi_noc_0
  }

  set_property -dict [ list \
   CONFIG.CATEGORY {aie} \
 ] [get_bd_intf_pins /axi_noc_0/M00_AXI]

  set_property -dict [ list \
   CONFIG.REGION {0} \
   CONFIG.CONNECTIONS {MC_0 {read_bw {1720} write_bw {1720} read_avg_burst {4} write_avg_burst {4}} M00_AXI {read_bw {500} write_bw {500} read_avg_burst {4} write_avg_burst {4}}} \
   CONFIG.DEST_IDS {M00_AXI:0x80} \
   CONFIG.NOC_PARAMS {} \
   CONFIG.CATEGORY {ps_cci} \
 ] [get_bd_intf_pins /axi_noc_0/S00_AXI]

  set_property -dict [ list \
   CONFIG.REGION {0} \
   CONFIG.CONNECTIONS {M00_AXI {read_bw {500} write_bw {500} read_avg_burst {4} write_avg_burst {4}} MC_1 {read_bw {1720} write_bw {1720} read_avg_burst {4} write_avg_burst {4}}} \
   CONFIG.DEST_IDS {M00_AXI:0x80} \
   CONFIG.NOC_PARAMS {} \
   CONFIG.CATEGORY {ps_cci} \
 ] [get_bd_intf_pins /axi_noc_0/S01_AXI]

  set_property -dict [ list \
   CONFIG.REGION {0} \
   CONFIG.CONNECTIONS {M00_AXI {read_bw {500} write_bw {500} read_avg_burst {4} write_avg_burst {4}} MC_2 {read_bw {1720} write_bw {1720} read_avg_burst {4} write_avg_burst {4}}} \
   CONFIG.DEST_IDS {M00_AXI:0x80} \
   CONFIG.NOC_PARAMS {} \
   CONFIG.CATEGORY {ps_cci} \
 ] [get_bd_intf_pins /axi_noc_0/S02_AXI]

  set_property -dict [ list \
   CONFIG.REGION {0} \
   CONFIG.CONNECTIONS {M00_AXI {read_bw {500} write_bw {500} read_avg_burst {4} write_avg_burst {4}} MC_3 {read_bw {1720} write_bw {1720} read_avg_burst {4} write_avg_burst {4}}} \
   CONFIG.DEST_IDS {M00_AXI:0x80} \
   CONFIG.NOC_PARAMS {} \
   CONFIG.CATEGORY {ps_cci} \
 ] [get_bd_intf_pins /axi_noc_0/S03_AXI]

  set_property -dict [ list \
   CONFIG.REGION {0} \
   CONFIG.CONNECTIONS {MC_0 {read_bw {1720} write_bw {1720} read_avg_burst {4} write_avg_burst {4}} M00_AXI {read_bw {500} write_bw {500} read_avg_burst {4} write_avg_burst {4}}} \
   CONFIG.DEST_IDS {M00_AXI:0x80} \
   CONFIG.NOC_PARAMS {} \
   CONFIG.CATEGORY {ps_rpu} \
 ] [get_bd_intf_pins /axi_noc_0/S04_AXI]

  set_property -dict [ list \
   CONFIG.REGION {0} \
   CONFIG.CONNECTIONS {M00_AXI {read_bw {500} write_bw {500} read_avg_burst {4} write_avg_burst {4}} MC_1 {read_bw {1720} write_bw {1720} read_avg_burst {4} write_avg_burst {4}}} \
   CONFIG.DEST_IDS {M00_AXI:0x80} \
   CONFIG.NOC_PARAMS {} \
   CONFIG.CATEGORY {ps_pmc} \
 ] [get_bd_intf_pins /axi_noc_0/S05_AXI]

  set_property -dict [ list \
   CONFIG.CONNECTIONS {M00_AXI {read_bw {500} write_bw {500} read_avg_burst {4} write_avg_burst {4}} MC_2 {read_bw {1720} write_bw {1720} read_avg_burst {4} write_avg_burst {4}}} \
   CONFIG.DEST_IDS {M00_AXI:0x80} \
   CONFIG.NOC_PARAMS {} \
   CONFIG.CATEGORY {pl} \
 ] [get_bd_intf_pins /axi_noc_0/S06_AXI]

  if { $hdmi_en == 1 } {
    set_property -dict [ list \
      CONFIG.CONNECTIONS {M00_AXI {read_bw {500} write_bw {500} read_avg_burst {4} write_avg_burst {4}} MC_3 {read_bw {500} write_bw {500} read_avg_burst {4} write_avg_burst {4}}} \
      CONFIG.DEST_IDS {M00_AXI:0x80} \
      CONFIG.NOC_PARAMS {} \
      CONFIG.CATEGORY {pl} \
    ] [get_bd_intf_pins /axi_noc_0/S07_AXI]
  }

  set_property -dict [ list \
   CONFIG.ASSOCIATED_BUSIF {S00_AXI} \
 ] [get_bd_pins /axi_noc_0/aclk0]

  set_property -dict [ list \
   CONFIG.ASSOCIATED_BUSIF {S01_AXI} \
 ] [get_bd_pins /axi_noc_0/aclk1]

  set_property -dict [ list \
   CONFIG.ASSOCIATED_BUSIF {S02_AXI} \
 ] [get_bd_pins /axi_noc_0/aclk2]

  set_property -dict [ list \
   CONFIG.ASSOCIATED_BUSIF {S03_AXI} \
 ] [get_bd_pins /axi_noc_0/aclk3]

  set_property -dict [ list \
   CONFIG.ASSOCIATED_BUSIF {S04_AXI} \
 ] [get_bd_pins /axi_noc_0/aclk4]

  set_property -dict [ list \
   CONFIG.ASSOCIATED_BUSIF {S05_AXI} \
 ] [get_bd_pins /axi_noc_0/aclk5]

  if { $hdmi_en == 1 } {
    set_property -dict [ list \
      CONFIG.ASSOCIATED_BUSIF {S06_AXI:S07_AXI} \
    ] [get_bd_pins /axi_noc_0/aclk6]
  }

  set_property -dict [ list \
   CONFIG.ASSOCIATED_BUSIF {M00_AXI} \
 ] [get_bd_pins /axi_noc_0/aclk7]

  # Create instance: rst_versal_cips_0_200M, and set properties
  set rst_versal_cips_0_200M [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset rst_versal_cips_0_200M ]

  # Create instance: versal_cips_0, and set properties
  set versal_cips_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:versal_cips versal_cips_0 ]
  set_property -dict [list \
    CONFIG.CLOCK_MODE {Custom} \
    CONFIG.DDR_MEMORY_MODE {Enable} \
    CONFIG.DEBUG_MODE {JTAG} \
    CONFIG.PS_BOARD_INTERFACE {ps_pmc_fixed_io} \
    CONFIG.PS_PL_CONNECTIVITY_MODE {Custom} \
    CONFIG.PS_PMC_CONFIG { \
      CLOCK_MODE {Custom} \
      DDR_MEMORY_MODE {Connectivity to DDR via NOC} \
      DEBUG_MODE {JTAG} \
      DESIGN_MODE {1} \
      PMC_BANK_0_IO_STANDARD {LVCMOS1.8} \
      PMC_BANK_1_IO_STANDARD {LVCMOS1.8} \
      PMC_CRP_HSM0_REF_CTRL_FREQMHZ {33.333333} \
      PMC_CRP_HSM1_REF_CTRL_FREQMHZ {133.333333} \
      PMC_CRP_PL0_REF_CTRL_FREQMHZ {200} \
      PMC_CRP_PL1_REF_CTRL_FREQMHZ {40} \
      PMC_GPIO_EMIO_PERIPHERAL_ENABLE {0} \
      PMC_I2CPMC_PERIPHERAL {{ENABLE 1} {IO {PMC_MIO 34 .. 35}}} \
      PMC_MIO27 {{AUX_IO 0} {DIRECTION in} {DRIVE_STRENGTH 8mA} {OUTPUT_DATA default} {PULL pullup} {SCHMITT 0} {SLEW slow} {USAGE GPIO}} \
      PMC_MIO37 {{AUX_IO 0} {DIRECTION in} {DRIVE_STRENGTH 8mA} {OUTPUT_DATA default} {PULL pullup} {SCHMITT 0} {SLEW slow} {USAGE GPIO}} \
      PMC_MIO51 {{AUX_IO 0} {DIRECTION out} {DRIVE_STRENGTH 8mA} {OUTPUT_DATA default} {PULL pullup} {SCHMITT 0} {SLEW slow} {USAGE GPIO}} \
      PMC_OSPI_PERIPHERAL {{ENABLE 0} {IO {PMC_MIO 0 .. 11}} {MODE Single}} \
      PMC_QSPI_FBCLK {{ENABLE 0} {IO {PMC_MIO 6}}} \
      PMC_QSPI_PERIPHERAL_DATA_MODE {x4} \
      PMC_QSPI_PERIPHERAL_ENABLE {1} \
      PMC_QSPI_PERIPHERAL_MODE {Dual Parallel} \
      PMC_REF_CLK_FREQMHZ {33.333333} \
      PMC_SD0 {{CD_ENABLE 0} {CD_IO {PMC_MIO 24}} {POW_ENABLE 0} {POW_IO {PMC_MIO 17}} {RESET_ENABLE 1} {RESET_IO {PMC_MIO 49}} {WP_ENABLE 0} {WP_IO {PMC_MIO 25}}} \
      PMC_SD0_DATA_TRANSFER_MODE {8Bit} \
      PMC_SD0_PERIPHERAL {{CLK_100_SDR_OTAP_DLY 0x00} {CLK_200_SDR_OTAP_DLY 0x2} {CLK_50_DDR_ITAP_DLY 0x1E} {CLK_50_DDR_OTAP_DLY 0x5} {CLK_50_SDR_ITAP_DLY 0x2C} {CLK_50_SDR_OTAP_DLY 0x5} {ENABLE 1} {IO\
{PMC_MIO 37 .. 49}}} \
      PMC_SD0_SLOT_TYPE {eMMC} \
      PMC_SD1 {{CD_ENABLE 1} {CD_IO {PMC_MIO 28}} {POW_ENABLE 0} {POW_IO {PMC_MIO 12}} {RESET_ENABLE 0} {RESET_IO {PMC_MIO 12}} {WP_ENABLE 0} {WP_IO {PMC_MIO 1}}} \
      PMC_SD1_DATA_TRANSFER_MODE {4Bit} \
      PMC_SD1_PERIPHERAL {{CLK_100_SDR_OTAP_DLY 0x00} {CLK_200_SDR_OTAP_DLY 0x00} {CLK_50_DDR_ITAP_DLY 0x00} {CLK_50_DDR_OTAP_DLY 0x00} {CLK_50_SDR_ITAP_DLY 0x2C} {CLK_50_SDR_OTAP_DLY 0x4} {ENABLE 1} {IO\
{PMC_MIO 26 .. 36}}} \
      PMC_SD1_SLOT_TYPE {SD 2.0} \
      PMC_USE_PMC_NOC_AXI0 {1} \
      PS_BANK_2_IO_STANDARD {LVCMOS1.8} \
      PS_BANK_3_IO_STANDARD {LVCMOS3.3} \
      PS_BOARD_INTERFACE {ps_pmc_fixed_io} \
      PS_ENET0_MDIO {{ENABLE 1} {IO {PS_MIO 24 .. 25}}} \
      PS_ENET0_PERIPHERAL {{ENABLE 1} {IO {PS_MIO 0 .. 11}}} \
      PS_GEN_IPI0_ENABLE {1} \
      PS_GEN_IPI1_ENABLE {1} \
      PS_GEN_IPI2_ENABLE {1} \
      PS_GEN_IPI3_ENABLE {1} \
      PS_GEN_IPI4_ENABLE {1} \
      PS_GEN_IPI5_ENABLE {1} \
      PS_GEN_IPI6_ENABLE {1} \
      PS_HSDP_EGRESS_TRAFFIC {JTAG} \
      PS_HSDP_INGRESS_TRAFFIC {JTAG} \
      PS_HSDP_MODE {NONE} \
      PS_I2C0_PERIPHERAL {{ENABLE 1} {IO EMIO}} \
      PS_I2C1_PERIPHERAL {{ENABLE 1} {IO {PS_MIO 16 .. 17}}} \
      PS_I2CSYSMON_PERIPHERAL {{ENABLE 1} {IO {PS_MIO 18 .. 19}}} \
      PS_IRQ_USAGE {{CH0 1} {CH1 0} {CH10 1} {CH11 1} {CH12 1} {CH13 1} {CH14 1} {CH15 1} {CH2 0} {CH3 0} {CH4 0} {CH5 0} {CH6 0} {CH7 0} {CH8 1} {CH9 1}} \
      PS_MIO22 {{AUX_IO 0} {DIRECTION in} {DRIVE_STRENGTH 8mA} {OUTPUT_DATA default} {PULL pullup} {SCHMITT 0} {SLEW slow} {USAGE GPIO}} \
      PS_MIO23 {{AUX_IO 0} {DIRECTION out} {DRIVE_STRENGTH 8mA} {OUTPUT_DATA default} {PULL pullup} {SCHMITT 0} {SLEW slow} {USAGE GPIO}} \
      PS_NUM_FABRIC_RESETS {1} \
      PS_PL_CONNECTIVITY_MODE {Custom} \
      PS_TTC0_PERIPHERAL_ENABLE {1} \
      PS_TTC1_PERIPHERAL_ENABLE {1} \
      PS_TTC2_PERIPHERAL_ENABLE {1} \
      PS_TTC3_PERIPHERAL_ENABLE {1} \
      PS_UART1_PERIPHERAL {{ENABLE 1} {IO {PS_MIO 12 .. 13}}} \
      PS_USB3_PERIPHERAL {{ENABLE 1} {IO {PMC_MIO 13 .. 25}}} \
      PS_USE_FPD_CCI_NOC {1} \
      PS_USE_FPD_CCI_NOC0 {1} \
      PS_USE_M_AXI_FPD {1} \
      PS_USE_NOC_LPD_AXI0 {1} \
      PS_USE_PMCPL_CLK0 {1} \
      PS_USE_PMCPL_CLK1 {1} \
      SMON_ALARMS {Set_Alarms_On} \
      SMON_ENABLE_TEMP_AVERAGING {0} \
      SMON_INTERFACE_TO_USE {I2C} \
      SMON_TEMP_AVERAGING_SAMPLES {0} \
      SMON_VAUX_CH0 {{ALARM_ENABLE 0} {ALARM_LOWER 0} {ALARM_UPPER 1} {AVERAGE_EN 0} {ENABLE 1} {IO_N LPD_MIO21_502} {IO_P LPD_MIO20_502} {MODE {1 V unipolar}} {NAME VAUX_CH0} {SUPPLY_NUM 0}} \
      SMON_VAUX_CH1 {{ALARM_ENABLE 0} {ALARM_LOWER 0} {ALARM_UPPER 1} {AVERAGE_EN 0} {ENABLE 1} {IO_N LPD_MIO15_502} {IO_P LPD_MIO14_502} {MODE {1 V unipolar}} {NAME VAUX_CH1} {SUPPLY_NUM 1}} \
    } \
  ] $versal_cips_0


  # Create instance: smartconnect_0, and set properties
  set smartconnect_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect smartconnect_0 ]
  set_property -dict [list \
    CONFIG.NUM_MI {10} \
    CONFIG.NUM_SI {1} \
  ] $smartconnect_0


  # Create instance: hdmi
  if { $hdmi_en == 1 } {
    create_hier_cell_hdmi [current_bd_instance .] hdmi

    # Create instance: iic_to_3wire_1, and set properties
    set iic_to_3wire_1 [ create_bd_cell -type ip -vlnv trenz.biz:user:iic_to_3wire iic_to_3wire_1 ]
    set_property CONFIG.C_MODE {0} $iic_to_3wire_1
  }



  # Create instance: ai_engine_0, and set properties
  set ai_engine_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:ai_engine ai_engine_0 ]

  set_property -dict [ list \
   CONFIG.CATEGORY {NOC} \
 ] [get_bd_intf_pins /ai_engine_0/S00_AXI]

  # Create instance: platform
  create_hier_cell_platform [current_bd_instance .] platform

  # Create interface connections
  connect_bd_intf_net -intf_net S00_AXI_1 [get_bd_intf_pins platform/S00_AXI] [get_bd_intf_pins smartconnect_0/M01_AXI]
  connect_bd_intf_net -intf_net axi_gpio_0_GPIO [get_bd_intf_ports C_LS1] [get_bd_intf_pins cruvi_1/C_LS1]
  connect_bd_intf_net -intf_net axi_gpio_1_GPIO [get_bd_intf_ports C_LS2] [get_bd_intf_pins cruvi_2/C_LS2]
  connect_bd_intf_net -intf_net axi_gpio_2_GPIO1 [get_bd_intf_ports USR] [get_bd_intf_pins axi_gpio_2/GPIO]
  connect_bd_intf_net -intf_net axi_noc_0_CH0_DDR4_0 [get_bd_intf_ports CH0_DDR4_0_0] [get_bd_intf_pins axi_noc_0/CH0_DDR4_0]
  connect_bd_intf_net -intf_net axi_noc_0_M00_AXI [get_bd_intf_pins ai_engine_0/S00_AXI] [get_bd_intf_pins axi_noc_0/M00_AXI]
  connect_bd_intf_net -intf_net platform_M00_AXI [get_bd_intf_pins platform/M00_AXI] [get_bd_intf_pins axi_noc_0/S06_AXI]
  connect_bd_intf_net -intf_net smartconnect_0_M00_AXI [get_bd_intf_pins smartconnect_0/M00_AXI] [get_bd_intf_pins cruvi_1/S_AXI]
  connect_bd_intf_net -intf_net smartconnect_0_M02_AXI [get_bd_intf_pins smartconnect_0/M02_AXI] [get_bd_intf_pins cruvi_2/S_AXI]
  connect_bd_intf_net -intf_net smartconnect_0_M03_AXI [get_bd_intf_pins smartconnect_0/M03_AXI] [get_bd_intf_pins axi_gpio_2/S_AXI]
  connect_bd_intf_net -intf_net smartconnect_0_M04_AXI [get_bd_intf_pins smartconnect_0/M04_AXI] [get_bd_intf_pins axi_chip2chip_0/s_axi]
  connect_bd_intf_net -intf_net smartconnect_0_M09_AXI [get_bd_intf_pins smartconnect_0/M09_AXI] [get_bd_intf_pins platform/s_axi]
  connect_bd_intf_net -intf_net sys_clk0_0_1 [get_bd_intf_ports sys_clk0_0] [get_bd_intf_pins axi_noc_0/sys_clk0]
  connect_bd_intf_net -intf_net versal_cips_0_FPD_CCI_NOC_0 [get_bd_intf_pins axi_noc_0/S00_AXI] [get_bd_intf_pins versal_cips_0/FPD_CCI_NOC_0]
  connect_bd_intf_net -intf_net versal_cips_0_FPD_CCI_NOC_1 [get_bd_intf_pins axi_noc_0/S01_AXI] [get_bd_intf_pins versal_cips_0/FPD_CCI_NOC_1]
  connect_bd_intf_net -intf_net versal_cips_0_FPD_CCI_NOC_2 [get_bd_intf_pins axi_noc_0/S02_AXI] [get_bd_intf_pins versal_cips_0/FPD_CCI_NOC_2]
  connect_bd_intf_net -intf_net versal_cips_0_FPD_CCI_NOC_3 [get_bd_intf_pins axi_noc_0/S03_AXI] [get_bd_intf_pins versal_cips_0/FPD_CCI_NOC_3]
  connect_bd_intf_net -intf_net versal_cips_0_I2C0 [get_bd_intf_pins versal_cips_0/I2C0] [get_bd_intf_pins iic_to_3wire_0/IIC]
  connect_bd_intf_net -intf_net versal_cips_0_LPD_AXI_NOC_0 [get_bd_intf_pins axi_noc_0/S04_AXI] [get_bd_intf_pins versal_cips_0/LPD_AXI_NOC_0]
  connect_bd_intf_net -intf_net versal_cips_0_M_AXI_FPD [get_bd_intf_pins versal_cips_0/M_AXI_FPD] [get_bd_intf_pins smartconnect_0/S00_AXI]
  connect_bd_intf_net -intf_net versal_cips_0_PMC_NOC_AXI_0 [get_bd_intf_pins axi_noc_0/S05_AXI] [get_bd_intf_pins versal_cips_0/PMC_NOC_AXI_0]

  if { $hdmi_en == 1 } {
    connect_bd_intf_net -intf_net hdmi_DDC_OUT [get_bd_intf_pins iic_to_3wire_1/IIC] [get_bd_intf_pins hdmi/DDC_OUT]
    connect_bd_intf_net -intf_net hdmi_m_axi_mm_video [get_bd_intf_pins axi_noc_0/S07_AXI] [get_bd_intf_pins hdmi/m_axi_mm_video]
    connect_bd_intf_net -intf_net smartconnect_0_M05_AXI [get_bd_intf_pins smartconnect_0/M05_AXI] [get_bd_intf_pins hdmi/s_axi_CTRL]
    connect_bd_intf_net -intf_net smartconnect_0_M06_AXI [get_bd_intf_pins hdmi/S_AXI_CPU_IN] [get_bd_intf_pins smartconnect_0/M06_AXI]
    connect_bd_intf_net -intf_net smartconnect_0_M07_AXI [get_bd_intf_pins smartconnect_0/M07_AXI] [get_bd_intf_pins hdmi/s_axi_lite]
    connect_bd_intf_net -intf_net smartconnect_0_M08_AXI [get_bd_intf_pins smartconnect_0/M08_AXI] [get_bd_intf_pins hdmi/S_AXI]
  }

  # Create port connections
  connect_bd_net -net A_IIC_SDA_i_1 [get_bd_ports A_IIC_SDA_I] [get_bd_pins iic_to_3wire_0/SDA_in]
  connect_bd_net -net C2C_RX_1 [get_bd_ports C2C_RX] [get_bd_pins axi_chip2chip_0/axi_c2c_selio_rx_data_in]
  connect_bd_net -net C2C_RX_CLK_1 [get_bd_ports C2C_RX_CLK] [get_bd_pins axi_chip2chip_0/axi_c2c_selio_rx_clk_in]
  connect_bd_net -net Net2 [get_bd_ports C_HS2_P] [get_bd_pins cruvi_2/C_HS2_P]
  connect_bd_net -net Net3 [get_bd_ports C_HS2_N] [get_bd_pins cruvi_2/C_HS2_N]
  connect_bd_net -net ai_engine_0_s00_axi_aclk [get_bd_pins ai_engine_0/s00_axi_aclk] [get_bd_pins axi_noc_0/aclk7]
  connect_bd_net -net axi_chip2chip_0_axi_c2c_selio_tx_clk_out [get_bd_pins axi_chip2chip_0/axi_c2c_selio_tx_clk_out] [get_bd_ports C2C_TX_CLK]
  connect_bd_net -net axi_chip2chip_0_axi_c2c_selio_tx_data_out [get_bd_pins axi_chip2chip_0/axi_c2c_selio_tx_data_out] [get_bd_ports C2C_TX]
  connect_bd_net -net axi_intc_parent_irq [get_bd_pins platform/irq] [get_bd_pins versal_cips_0/pl_ps_irq0]
  connect_bd_net -net cruvi_1_iic2intc_irpt [get_bd_pins cruvi_1/iic2intc_irpt] [get_bd_pins versal_cips_0/pl_ps_irq11]
  connect_bd_net -net cruvi_2_iic2intc_irpt [get_bd_pins cruvi_2/iic2intc_irpt] [get_bd_pins versal_cips_0/pl_ps_irq12]
  connect_bd_net -net iic_to_3wire_0_SCL_out [get_bd_pins iic_to_3wire_0/SCL_out] [get_bd_ports A_IIC_SCL_O]
  connect_bd_net -net iic_to_3wire_0_SDA_out [get_bd_pins iic_to_3wire_0/SDA_out] [get_bd_ports A_IIC_SDA_O]
  connect_bd_net -net rst_versal_cips_0_299M_peripheral_aresetn [get_bd_pins rst_versal_cips_0_200M/peripheral_aresetn] [get_bd_pins cruvi_2/s_axi_aresetn] [get_bd_pins cruvi_1/s_axi_aresetn]
  connect_bd_net -net versal_cips_0_fpd_cci_noc_axi0_clk [get_bd_pins versal_cips_0/fpd_cci_noc_axi0_clk] [get_bd_pins axi_noc_0/aclk0]
  connect_bd_net -net versal_cips_0_fpd_cci_noc_axi1_clk [get_bd_pins versal_cips_0/fpd_cci_noc_axi1_clk] [get_bd_pins axi_noc_0/aclk1]
  connect_bd_net -net versal_cips_0_fpd_cci_noc_axi2_clk [get_bd_pins versal_cips_0/fpd_cci_noc_axi2_clk] [get_bd_pins axi_noc_0/aclk2]
  connect_bd_net -net versal_cips_0_fpd_cci_noc_axi3_clk [get_bd_pins versal_cips_0/fpd_cci_noc_axi3_clk] [get_bd_pins axi_noc_0/aclk3]
  connect_bd_net -net versal_cips_0_lpd_axi_noc_clk [get_bd_pins versal_cips_0/lpd_axi_noc_clk] [get_bd_pins axi_noc_0/aclk4]
  connect_bd_net -net versal_cips_0_pl0_resetn [get_bd_pins versal_cips_0/pl0_resetn] [get_bd_pins rst_versal_cips_0_200M/ext_reset_in] [get_bd_pins platform/ext_reset_in]
  connect_bd_net -net versal_cips_0_pl2_ref_clk [get_bd_pins versal_cips_0/pl1_ref_clk] [get_bd_pins axi_chip2chip_0/axi_c2c_phy_clk]
  connect_bd_net -net versal_cips_0_pmc_axi_noc_axi0_clk [get_bd_pins versal_cips_0/pmc_axi_noc_axi0_clk] [get_bd_pins axi_noc_0/aclk5]

  if { $hdmi_en == 1 } {
    connect_bd_net -net DDC_SDA_I_1 [get_bd_ports DDC_SDA_I] [get_bd_pins iic_to_3wire_1/SDA_in]
    connect_bd_net -net iic_to_3wire_1_SCL_out [get_bd_pins iic_to_3wire_1/SCL_out] [get_bd_ports DDC_SCL_O]
    connect_bd_net -net iic_to_3wire_1_SDA_out [get_bd_pins iic_to_3wire_1/SDA_out] [get_bd_ports DDC_SDA_O]
    connect_bd_net -net HPD_1 [get_bd_ports HPD] [get_bd_pins hdmi/HPD]
    connect_bd_net -net hdmi_interrupt [get_bd_pins hdmi/interrupt] [get_bd_pins versal_cips_0/pl_ps_irq14]
    connect_bd_net -net hdmi_irq [get_bd_pins hdmi/irq] [get_bd_pins versal_cips_0/pl_ps_irq13]
    connect_bd_net -net xlconcat_0_dout [get_bd_pins hdmi/TMDS_P] [get_bd_ports TMDS_P]
    connect_bd_net -net xlconcat_1_dout [get_bd_pins hdmi/TMDS_N] [get_bd_ports TMDS_N]

    connect_bd_net -net rst_versal_cips_0_299M_interconnect_aresetn [get_bd_pins rst_versal_cips_0_200M/interconnect_aresetn] [get_bd_pins cruvi_1/aresetn] [get_bd_pins cruvi_2/aresetn] [get_bd_ports C2C_RST] [get_bd_pins axi_chip2chip_0/s_aresetn] [get_bd_pins axi_gpio_2/s_axi_aresetn] [get_bd_pins smartconnect_0/aresetn] [get_bd_pins hdmi/s_axi_aresetn] [get_bd_pins platform/C2C_RST]
    connect_bd_net -net versal_cips_0_pl0_ref_clk [get_bd_pins versal_cips_0/pl0_ref_clk] [get_bd_pins cruvi_2/s_axi_aclk] [get_bd_pins cruvi_1/s_axi_aclk] [get_bd_pins rst_versal_cips_0_200M/slowest_sync_clk] [get_bd_pins hdmi/s_axis_video_aclk] [get_bd_pins axi_chip2chip_0/s_aclk] [get_bd_pins axi_chip2chip_0/idelay_ref_clk] [get_bd_pins axi_gpio_2/s_axi_aclk] [get_bd_pins axi_noc_0/aclk6] [get_bd_pins smartconnect_0/aclk] [get_bd_pins versal_cips_0/m_axi_fpd_aclk] [get_bd_pins platform/aclk]

  } else {
    connect_bd_net -net rst_versal_cips_0_299M_interconnect_aresetn [get_bd_pins rst_versal_cips_0_200M/interconnect_aresetn] [get_bd_pins cruvi_1/aresetn] [get_bd_pins cruvi_2/aresetn] [get_bd_ports C2C_RST] [get_bd_pins axi_chip2chip_0/s_aresetn] [get_bd_pins axi_gpio_2/s_axi_aresetn] [get_bd_pins smartconnect_0/aresetn] [get_bd_pins platform/C2C_RST]
    connect_bd_net -net versal_cips_0_pl0_ref_clk [get_bd_pins versal_cips_0/pl0_ref_clk] [get_bd_pins cruvi_2/s_axi_aclk] [get_bd_pins cruvi_1/s_axi_aclk] [get_bd_pins rst_versal_cips_0_200M/slowest_sync_clk] [get_bd_pins axi_chip2chip_0/s_aclk] [get_bd_pins axi_chip2chip_0/idelay_ref_clk] [get_bd_pins axi_gpio_2/s_axi_aclk] [get_bd_pins axi_noc_0/aclk6] [get_bd_pins smartconnect_0/aclk] [get_bd_pins versal_cips_0/m_axi_fpd_aclk] [get_bd_pins platform/aclk]
  }


  # Create address segments
  assign_bd_address -offset 0x020000000000 -range 0x000100000000 -target_address_space [get_bd_addr_spaces versal_cips_0/FPD_CCI_NOC_0] [get_bd_addr_segs ai_engine_0/S00_AXI/AIE_ARRAY_0] -force
  assign_bd_address -offset 0x00000000 -range 0x80000000 -target_address_space [get_bd_addr_spaces versal_cips_0/FPD_CCI_NOC_0] [get_bd_addr_segs axi_noc_0/S00_AXI/C0_DDR_LOW0] -force
  assign_bd_address -offset 0x000800000000 -range 0x000180000000 -target_address_space [get_bd_addr_spaces versal_cips_0/FPD_CCI_NOC_0] [get_bd_addr_segs axi_noc_0/S00_AXI/C0_DDR_LOW1] -force
  assign_bd_address -offset 0x020000000000 -range 0x000100000000 -target_address_space [get_bd_addr_spaces versal_cips_0/FPD_CCI_NOC_1] [get_bd_addr_segs ai_engine_0/S00_AXI/AIE_ARRAY_0] -force
  assign_bd_address -offset 0x00000000 -range 0x80000000 -target_address_space [get_bd_addr_spaces versal_cips_0/FPD_CCI_NOC_1] [get_bd_addr_segs axi_noc_0/S01_AXI/C1_DDR_LOW0] -force
  assign_bd_address -offset 0x000800000000 -range 0x000180000000 -target_address_space [get_bd_addr_spaces versal_cips_0/FPD_CCI_NOC_1] [get_bd_addr_segs axi_noc_0/S01_AXI/C1_DDR_LOW1] -force
  assign_bd_address -offset 0x020000000000 -range 0x000100000000 -target_address_space [get_bd_addr_spaces versal_cips_0/FPD_CCI_NOC_2] [get_bd_addr_segs ai_engine_0/S00_AXI/AIE_ARRAY_0] -force
  assign_bd_address -offset 0x00000000 -range 0x80000000 -target_address_space [get_bd_addr_spaces versal_cips_0/FPD_CCI_NOC_2] [get_bd_addr_segs axi_noc_0/S02_AXI/C2_DDR_LOW0] -force
  assign_bd_address -offset 0x000800000000 -range 0x000180000000 -target_address_space [get_bd_addr_spaces versal_cips_0/FPD_CCI_NOC_2] [get_bd_addr_segs axi_noc_0/S02_AXI/C2_DDR_LOW1] -force
  assign_bd_address -offset 0x020000000000 -range 0x000100000000 -target_address_space [get_bd_addr_spaces versal_cips_0/FPD_CCI_NOC_3] [get_bd_addr_segs ai_engine_0/S00_AXI/AIE_ARRAY_0] -force
  assign_bd_address -offset 0x00000000 -range 0x80000000 -target_address_space [get_bd_addr_spaces versal_cips_0/FPD_CCI_NOC_3] [get_bd_addr_segs axi_noc_0/S03_AXI/C3_DDR_LOW0] -force
  assign_bd_address -offset 0x000800000000 -range 0x000180000000 -target_address_space [get_bd_addr_spaces versal_cips_0/FPD_CCI_NOC_3] [get_bd_addr_segs axi_noc_0/S03_AXI/C3_DDR_LOW1] -force
  assign_bd_address -offset 0x020000000000 -range 0x000100000000 -target_address_space [get_bd_addr_spaces versal_cips_0/LPD_AXI_NOC_0] [get_bd_addr_segs ai_engine_0/S00_AXI/AIE_ARRAY_0] -force
  assign_bd_address -offset 0x00000000 -range 0x80000000 -target_address_space [get_bd_addr_spaces versal_cips_0/LPD_AXI_NOC_0] [get_bd_addr_segs axi_noc_0/S04_AXI/C0_DDR_LOW0] -force
  assign_bd_address -offset 0x000800000000 -range 0x000180000000 -target_address_space [get_bd_addr_spaces versal_cips_0/LPD_AXI_NOC_0] [get_bd_addr_segs axi_noc_0/S04_AXI/C0_DDR_LOW1] -force
  assign_bd_address -offset 0xA8000000 -range 0x08000000 -target_address_space [get_bd_addr_spaces versal_cips_0/M_AXI_FPD] [get_bd_addr_segs axi_chip2chip_0/s_axi/Mem0] -force
  assign_bd_address -offset 0xA40B0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces versal_cips_0/M_AXI_FPD] [get_bd_addr_segs cruvi_1/axi_gpio_0/S_AXI/Reg] -force
  assign_bd_address -offset 0xA40E0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces versal_cips_0/M_AXI_FPD] [get_bd_addr_segs cruvi_2/axi_gpio_1/S_AXI/Reg] -force
  assign_bd_address -offset 0xA40A0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces versal_cips_0/M_AXI_FPD] [get_bd_addr_segs axi_gpio_2/S_AXI/Reg] -force
  assign_bd_address -offset 0xA40C0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces versal_cips_0/M_AXI_FPD] [get_bd_addr_segs cruvi_1/axi_gpio_3/S_AXI/Reg] -force
  assign_bd_address -offset 0xA40F0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces versal_cips_0/M_AXI_FPD] [get_bd_addr_segs cruvi_2/axi_gpio_4/S_AXI/Reg] -force
  assign_bd_address -offset 0xA40D0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces versal_cips_0/M_AXI_FPD] [get_bd_addr_segs cruvi_1/axi_iic_0/S_AXI/Reg] -force
  assign_bd_address -offset 0xA4100000 -range 0x00010000 -target_address_space [get_bd_addr_spaces versal_cips_0/M_AXI_FPD] [get_bd_addr_segs cruvi_2/axi_iic_1/S_AXI/Reg] -force
  assign_bd_address -offset 0xA4140000 -range 0x00010000 -target_address_space [get_bd_addr_spaces versal_cips_0/M_AXI_FPD] [get_bd_addr_segs platform/axi_intc_parent/S_AXI/Reg] -force
  assign_bd_address -offset 0xA4150000 -range 0x00010000 -target_address_space [get_bd_addr_spaces versal_cips_0/M_AXI_FPD] [get_bd_addr_segs platform/dummy_slave_0/S_AXI/Reg] -force
  assign_bd_address -offset 0x020000000000 -range 0x000100000000 -target_address_space [get_bd_addr_spaces versal_cips_0/PMC_NOC_AXI_0] [get_bd_addr_segs ai_engine_0/S00_AXI/AIE_ARRAY_0] -force
  assign_bd_address -offset 0x00000000 -range 0x80000000 -target_address_space [get_bd_addr_spaces versal_cips_0/PMC_NOC_AXI_0] [get_bd_addr_segs axi_noc_0/S05_AXI/C1_DDR_LOW0] -force
  assign_bd_address -offset 0x000800000000 -range 0x000180000000 -target_address_space [get_bd_addr_spaces versal_cips_0/PMC_NOC_AXI_0] [get_bd_addr_segs axi_noc_0/S05_AXI/C1_DDR_LOW1] -force
  assign_bd_address -offset 0x020000000000 -range 0x000100000000 -target_address_space [get_bd_addr_spaces platform/dummy_master/Master_AXI] [get_bd_addr_segs ai_engine_0/S00_AXI/AIE_ARRAY_0] -force
  assign_bd_address -offset 0x00000000 -range 0x80000000 -target_address_space [get_bd_addr_spaces platform/dummy_master/Master_AXI] [get_bd_addr_segs axi_noc_0/S06_AXI/C2_DDR_LOW0] -force
  assign_bd_address -offset 0x000800000000 -range 0x000180000000 -target_address_space [get_bd_addr_spaces platform/dummy_master/Master_AXI] [get_bd_addr_segs axi_noc_0/S06_AXI/C2_DDR_LOW1] -force

  if { $hdmi_en == 1 } {
    assign_bd_address -offset 0xA4170000 -range 0x00010000 -target_address_space [get_bd_addr_spaces versal_cips_0/M_AXI_FPD] [get_bd_addr_segs hdmi/axi_gpio_0/S_AXI/Reg] -force
    assign_bd_address -offset 0xA4160000 -range 0x00010000 -target_address_space [get_bd_addr_spaces versal_cips_0/M_AXI_FPD] [get_bd_addr_segs hdmi/clk_wizard_1/s_axi_lite/Reg] -force
    assign_bd_address -offset 0xA5000000 -range 0x00020000 -target_address_space [get_bd_addr_spaces versal_cips_0/M_AXI_FPD] [get_bd_addr_segs hdmi/v_hdmi_txss1_0/S_AXI_CPU_IN/Reg] -force
    assign_bd_address -offset 0xA4090000 -range 0x00010000 -target_address_space [get_bd_addr_spaces versal_cips_0/M_AXI_FPD] [get_bd_addr_segs hdmi/v_mix_0/s_axi_CTRL/Reg] -force
    assign_bd_address -offset 0x020000000000 -range 0x000100000000 -target_address_space [get_bd_addr_spaces hdmi/v_mix_0/Data_m_axi_mm_video1] [get_bd_addr_segs ai_engine_0/S00_AXI/AIE_ARRAY_0] -force
    assign_bd_address -offset 0x00000000 -range 0x80000000 -target_address_space [get_bd_addr_spaces hdmi/v_mix_0/Data_m_axi_mm_video1] [get_bd_addr_segs axi_noc_0/S07_AXI/C3_DDR_LOW0] -force
    assign_bd_address -offset 0x000800000000 -range 0x000180000000 -target_address_space [get_bd_addr_spaces hdmi/v_mix_0/Data_m_axi_mm_video1] [get_bd_addr_segs axi_noc_0/S07_AXI/C3_DDR_LOW1] -force
  }


  # Restore current instance
  current_bd_instance $oldCurInst

  # Create PFM attributes
  set_property PFM_NAME {trenz:te0950_23_1lse:te0950:1.0} [get_files [current_bd_design].bd]

  if { $hdmi_en == 1 } {
    set_property PFM.AXI_PORT {S08_AXI {memport "S_AXI_NOC" sptag "DDR"} S09_AXI {memport "S_AXI_NOC" sptag "DDR"} S10_AXI {memport "S_AXI_NOC" sptag "DDR"} S11_AXI {memport "S_AXI_NOC" sptag "DDR"} S12_AXI {memport "S_AXI_NOC" sptag "DDR"} S13_AXI {memport "S_AXI_NOC" sptag "DDR"} S14_AXI {memport "S_AXI_NOC" sptag "DDR"} } [get_bd_cells /axi_noc_0]
  } else {
    set_property PFM.AXI_PORT {S07_AXI {memport "S_AXI_NOC" sptag "DDR" memory "" is_range "true"} S08_AXI {memport "S_AXI_NOC" sptag "DDR" memory "" is_range "true"} S09_AXI {memport "S_AXI_NOC" sptag "DDR" memory "" is_range "true"} S10_AXI {memport "S_AXI_NOC" sptag "DDR" memory "" is_range "true"}} [get_bd_cells /axi_noc_0]
  }

  set_property PFM.IRQ {intr { id 0 range 32 }} [get_bd_cells /platform/axi_intc_parent]
  set_property PFM.CLOCK {clk_out1 {id "14" is_default "false" proc_sys_reset "/platform/proc_sys_reset_0" status "fixed" freq_hz "100000000"} clk_out2 {id "16" is_default "false" proc_sys_reset "/platform/proc_sys_reset_1" status "fixed" freq_hz "150000000"} clk_out3 {id "17" is_default "false" proc_sys_reset "/platform/proc_sys_reset_5" status "fixed" freq_hz "200000000"} clk_out4 {id "18" is_default "false" proc_sys_reset "/platform/proc_sys_reset_4" status "fixed" freq_hz "250000000"} clk_out5 {id "19" is_default "true" proc_sys_reset "/platform/proc_sys_reset_3" status "fixed" freq_hz "300000000"}} [get_bd_cells /platform/clk_wizard_0]
  set_property PFM.AXI_PORT {M01_AXI {memport "M_AXI_GP" sptag "" memory "" is_range "true"} M02_AXI {memport "M_AXI_GP" sptag "" memory "" is_range "true"} M03_AXI {memport "M_AXI_GP" sptag "" memory "" is_range "true"} M04_AXI {memport "M_AXI_GP" sptag "" memory "" is_range "true"} M05_AXI {memport "M_AXI_GP" sptag "" memory "" is_range "true"} M06_AXI {memport "M_AXI_GP" sptag "" memory "" is_range "true"} M07_AXI {memport "M_AXI_GP" sptag "" memory "" is_range "true"} M08_AXI {memport "M_AXI_GP" sptag "" memory "" is_range "true"} M09_AXI {memport "M_AXI_GP" sptag "" memory "" is_range "true"} M10_AXI {memport "M_AXI_GP" sptag "" memory "" is_range "true"} M11_AXI {memport "M_AXI_GP" sptag "" memory "" is_range "true"} M12_AXI {memport "M_AXI_GP" sptag "" memory "" is_range "true"} M13_AXI {memport "M_AXI_GP" sptag "" memory "" is_range "true"} M14_AXI {memport "M_AXI_GP" sptag "" memory "" is_range "true"} M15_AXI {memport "M_AXI_GP" sptag "" memory "" is_range "true"}} [get_bd_cells /platform/fpm2]


  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""



