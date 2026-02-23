# set_property PACKAGE_PIN A13 [get_ports CSI_scl_io]; #CSI_SCL
# set_property PACKAGE_PIN B13 [get_ports CSI_sda_io]; #CSI_SDA

# set_property IOSTANDARD LVCMOS33 [get_ports CSI_*]


# set_property PACKAGE_PIN F11 [get_ports {CSI_GPIO_tri_io[0]}]; #CSI_GPIO0
# set_property PACKAGE_PIN E11 [get_ports {CSI_GPIO_tri_io[1]}]; #CSI_GPIO1

# set_property IOSTANDARD LVCMOS33 [get_ports {CSI_GPIO_tri_io*}]


set_property IOSTANDARD DIFF_HSTL_I_12 [get_ports {TMDS_P[*]}]

set_property PACKAGE_PIN C25 [get_ports {TMDS_P[0]}];  #HS1_B1

set_property PACKAGE_PIN C22 [get_ports {TMDS_P[3]}];  #HS1_A3
set_property PACKAGE_PIN A23 [get_ports {TMDS_P[2]}];  #HS1_A2
set_property PACKAGE_PIN A25 [get_ports {TMDS_P[1]}];  #HS1_A1

set_property PACKAGE_PIN T24 [get_ports {HPD}]; #T24 V_L12_N
set_property IOSTANDARD LVCMOS12 [get_ports {HPD}]

set_property PACKAGE_PIN L22 [get_ports {DDC_SCL_O}]; #L22 V_L22_N
set_property PACKAGE_PIN N25 [get_ports {DDC_SDA_I}]; #N25 V_L26_P
set_property PACKAGE_PIN M25 [get_ports {DDC_SDA_O}]; #M25 V_L26_N

set_property IOSTANDARD LVCMOS12 [get_ports {DDC_*}]

