cmake_minimum_required(VERSION 3.6)
project(avs-gst-resnet50 VERSION 1.0.0)

include(CTest)
include(CPack)
enable_testing()

aux_source_directory(. SOURCES)
message(STATUS "My sources: " ${SOURCES})
add_executable(${CMAKE_PROJECT_NAME} ${SOURCES})

#set(SYSROOT /media/bigger_data/user_homes/hoefle/projects/customer/trenz/TE0950_TRD_FROM_MARKUS/te0950_platform/sw/te0950/build/tmp/work/cortexa72-cortexa53-xilinx-linux/avs-gst-resnet50/1.0-r0/recipe-sysroot)

#get_cmake_property(_variableNames VARIABLES)
#list (SORT _variableNames)
#foreach (_variableName ${_variableNames})
#    message(STATUS "${_variableName}=${${_variableName}}")
#endforeach()


set(SYSROOT $ENV{PKG_CONFIG_SYSROOT_DIR})

include(GNUInstallDirs)


find_package(OpenCV REQUIRED)

find_package(PkgConfig REQUIRED)


pkg_search_module(GLIB REQUIRED glib-2.0) 
pkg_check_modules(GSTREAMER REQUIRED gstreamer-1.0)
pkg_check_modules(GSTBASE REQUIRED gstreamer-base-1.0) 
pkg_check_modules(GST_APP REQUIRED gstreamer-app-1.0)
pkg_check_modules(GST_VIDEO REQUIRED gstreamer-video-1.0)

#target_include_directories(${CMAKE_PROJECT_NAME} PRIVATE ${GST_INCLUDE_DIRS})
#target_link_libraries(${CMAKE_PROJECT_NAME} ${GST_LIBRARIES})


include_directories(${SYSROOT}/usr/include/gstreamer-1.0)
include_directories(${SYSROOT}/usr/lib/glib-2.0/include)
include_directories(${SYSROOT}/usr/include/glib-2.0)

target_link_libraries(${CMAKE_PROJECT_NAME} opencv_core)
target_link_libraries(${CMAKE_PROJECT_NAME} opencv_highgui)
target_link_libraries(${CMAKE_PROJECT_NAME} opencv_imgcodecs)
target_link_libraries(${CMAKE_PROJECT_NAME} opencv_imgproc)
target_link_libraries(${CMAKE_PROJECT_NAME} opencv_videoio)

target_link_libraries(${CMAKE_PROJECT_NAME} gstreamer-1.0)
target_link_libraries(${CMAKE_PROJECT_NAME} gstcontroller-1.0)
target_link_libraries(${CMAKE_PROJECT_NAME} gstapp-1.0)

target_link_libraries(${CMAKE_PROJECT_NAME} vart-runner)
target_link_libraries(${CMAKE_PROJECT_NAME} xir)
target_link_libraries(${CMAKE_PROJECT_NAME} glog)

target_link_libraries(${CMAKE_PROJECT_NAME} gobject-2.0)
target_link_libraries(${CMAKE_PROJECT_NAME} glib-2.0)


set(CMAKE_CXX_STANDARD 20)

target_compile_options(${PROJECT_NAME} PRIVATE
  -Wall -Wextra -Wpedantic -Wshadow -Wconversion
)

set(CPACK_PROJECT_NAME ${PROJECT_NAME})
set(CPACK_PROJECT_VERSION ${PROJECT_VERSION})
#set(CMAKE_SYSROOT $ENV{SYSROOT})
#set(CMAKE_C_COMPILER aarch64-linux-gnu-gcc)
#set(CMAKE_CXX_COMPILER aarch64-linux-gnu-g++)



