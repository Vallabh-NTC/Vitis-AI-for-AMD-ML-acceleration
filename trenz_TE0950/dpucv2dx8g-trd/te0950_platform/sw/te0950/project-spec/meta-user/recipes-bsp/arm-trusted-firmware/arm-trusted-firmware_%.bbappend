#Hard fix for AMD 2023.2 Bug, set UART1 as console, otherwise BL31 gets stuck
ATF_CONSOLE = "pl011_1"
