# puts "######### $argv0 #########"
set BUILD_DIR .
set PROJ_NAME TE0950_VAI
set XSA_DIR $BUILD_DIR
set PROJ_PATH $BUILD_DIR/$PROJ_NAME.xpr

open_project $PROJ_PATH

write_hw_platform -fixed -force -include_bit -file $XSA_DIR/$PROJ_NAME.xsa

