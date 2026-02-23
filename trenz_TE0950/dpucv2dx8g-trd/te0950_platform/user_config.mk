# ****************************************************************************
# Enable/Disable HDMI output - 1->Enable/0->Disable
# ****************************************************************************
HDMI_EN = 0
# ****************************************************************************

# ****************************************************************************
# Relative path from this folder to system-user.dtsi to modify it according to ${HDMI_EN}
DTSI_FILE = sw/te0950/project-spec/meta-user/recipes-bsp/device-tree/files/system-user.dtsi
# ****************************************************************************

# ****************************************************************************
# Set number of jobs of the HW compilation to max (all available CPU cores/threads)
#JOBS = $(shell nproc)
# or set your own number
JOBS = 8
