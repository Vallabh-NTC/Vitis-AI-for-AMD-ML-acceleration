# Vitis-AI + Trenz TE0950 (Versal VE2302)

This repository contains the hardware platform build environment for the
Trenz TE0950 module (Versal VE2302) using Vivado 2023.2.

---

## Environment

- OS: Ubuntu 24.04 LTS (64-bit)
- Vivado: 2023.2
- Vitis: 2023.2
- Board: Trenz TE0950
- Device: xcve2302

---

## Setup

1. Install Vivado 2023.2 + Vitis 2023.2 natively.
2. In case of running Vivado on Ubuntu 24.04 do this:
   2.1 cd 
   2.2 wget http://archive.ubuntu.com/ubuntu/pool/universe/n/ncurses/libtinfo5_6.3-2ubuntu0.1_amd64.deb
   2.3 wget http://archive.ubuntu.com/ubuntu/pool/universe/n/ncurses/libncurses5_6.3-2ubuntu0.1_amd64.deb
   2.4 sudo dpkg -i libtinfo5_6.3-2ubuntu0.1_amd64.deb
   2.5 sudo dpkg -i libncurses5_6.3-2ubuntu0.1_amd64.deb
3. Source tools:

   source /opt/Xilinx/Vitis/2023.2/settings64.sh

3. Verify:

   vivado -version

---

## Hardware Build

Navigate to:

    trenz_TE0950/dpucv2dx8g-trd/te0950_platform

Build hardware:

    make -C hw

If system instability occurs, reduce parallel jobs in:

    user_config.mk

Example:

    JOBS = 8

---

## Notes

- Some TE0950 boards contain Engineering Sample (ES) silicon.
- ES devices require Early Access license from AMD.
- Standard trial license may not enable synthesis for xcve2302 ES.

---

## License

If synthesis fails with:

    A valid license was not found for feature 'Synthesis'

Contact AMD support and request an ES license for xcve2302.

---

## Repository Structure
