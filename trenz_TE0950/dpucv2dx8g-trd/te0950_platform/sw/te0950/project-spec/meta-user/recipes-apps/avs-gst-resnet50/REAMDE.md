

# How to build

1) source the sdk (built by petalinux)
`
source ../../sdk/environment-setup-cortexa72-cortexa53-xilinx-linux
`

2) Build
```
mkdir build
cd build
cmake ../src/
make VERBOSE=1
```


# Launch application
1) On PC
```
gst-launch-1.0 udpsrc port=5000 ! application/x-rtp, media=video, encoding-name=JPEG, payload=26, clock-rate=90000 ! rtpjpegdepay ! jpegdec ! queue ! videoconvert ! fpsdisplaysink video-sink=autovideosink text-overlay=true sync=true
```
2) target
```
scp mnist root@192.168.222.104:/tmp
ssh root@192.168.222.104 bash -ic /tmp/mnist
```

# TODO

- Use a config file instead of hardcoded values in main.cpp
- Clean Up CMakeLists so that it can be used for yocto as well as standalone

