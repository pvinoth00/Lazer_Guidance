
## System Clock (125 MHz on-board oscillator)
set_property -dict { PACKAGE_PIN H16   IOSTANDARD LVCMOS33 } [get_ports { clk }];
#IO_L13P_T2_MRCC_35 Sch=sysclk
create_clock -add -name sys_clk_pin -period 8.00 -waveform {0 4} [get_ports { clk }];




## CS (Chip Select) - Active Low
set_property -dict { PACKAGE_PIN Y18  IOSTANDARD LVCMOS33 } [get_ports { cs }];
#IO_L17P_T2_34 Sch=JA1_P (JA Pin 1)

## MOSI (Master Out Slave In) - FPGA to Pixy2
set_property -dict { PACKAGE_PIN Y19  IOSTANDARD LVCMOS33 } [get_ports { mosi }];
#IO_L17N_T2_34 Sch=JA1_N (JA Pin 2)

## MISO (Master In Slave Out) - Pixy2 to FPGA
set_property -dict { PACKAGE_PIN Y16  IOSTANDARD LVCMOS33 } [get_ports { miso }];
#IO_L7P_T1_34 Sch=JA2_P (JA Pin 3)

## SCK (SPI Clock)
set_property -dict { PACKAGE_PIN Y17  IOSTANDARD LVCMOS33 } [get_ports { sck }];
#IO_L7N_T1_34 Sch=JA2_N (JA Pin 4)