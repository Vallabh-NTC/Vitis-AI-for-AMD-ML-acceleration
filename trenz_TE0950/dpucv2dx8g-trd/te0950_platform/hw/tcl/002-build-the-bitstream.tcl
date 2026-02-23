# puts "######### $argv0 #########"

# parse arguments
for { set i 0 } { $i < $argc } { incr i } {
  # jobs
  if { [lindex $argv $i] == "-jobs" } {
    incr i
    set jobs [lindex $argv $i]
  }
}

# set to maximum ... tool set its maximum
set_param general.maxThreads 32

set BUILD_DIR .
set PROJ_NAME TE0950_VAI
set XSA_DIR $BUILD_DIR
set PROJ_PATH $BUILD_DIR/$PROJ_NAME.xpr

open_project $PROJ_PATH

update_compile_order -fileset sources_1
launch_runs impl_1 -to_step write_device_image -jobs $jobs
wait_on_run -timeout 90 impl_1

