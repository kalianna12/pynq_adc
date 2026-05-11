## ============================================================
## PYNQ-Z2 PL-only pin frequency test
## Disconnect all external modules before using this bitstream.
## Only connect logic analyzer probes and a shared GND.
## ============================================================

## 125 MHz PL clock
set_property PACKAGE_PIN H16 [get_ports clk_125m]
set_property IOSTANDARD LVCMOS33 [get_ports clk_125m]
create_clock -period 8.000 -name clk_125m [get_ports clk_125m]

## ============================================================
## Raspberry Pi Header GPIO test
## Hardware pins are tested from right to left, top row first,
## then right to left, bottom row.
## IMPORTANT: PACKAGE_PIN values below use the measured Logic/XDC
## correction table, not the hardware label directly.
## ============================================================

## Top row, right to left
set_property PACKAGE_PIN W18 [get_ports gpio_01_w18]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_01_w18]

set_property PACKAGE_PIN W19 [get_ports gpio_02_w19]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_02_w19]

set_property PACKAGE_PIN Y18 [get_ports gpio_03_v6]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_03_v6]

set_property PACKAGE_PIN U7 [get_ports gpio_04_u7]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_04_u7]

set_property PACKAGE_PIN V7 [get_ports gpio_05_v7]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_05_v7]

set_property PACKAGE_PIN U8 [get_ports gpio_06_u8]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_06_u8]

set_property PACKAGE_PIN V8 [get_ports gpio_07_v8]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_07_v8]

set_property PACKAGE_PIN V10 [get_ports gpio_08_v10]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_08_v10]

set_property PACKAGE_PIN W10 [get_ports gpio_09_w10]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_09_w10]

set_property PACKAGE_PIN Y16 [get_ports gpio_10_y16]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_10_y16]

set_property PACKAGE_PIN Y19 [get_ports gpio_11_y6]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_11_y6]

set_property PACKAGE_PIN U18 [get_ports gpio_12_y7]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_12_y7]

set_property PACKAGE_PIN W8 [get_ports gpio_13_w8]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_13_w8]

set_property PACKAGE_PIN Y8 [get_ports gpio_14_y8]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_14_y8]

set_property PACKAGE_PIN W9 [get_ports gpio_15_w9]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_15_w9]

## Bottom row, right to left
set_property PACKAGE_PIN V6 [get_ports gpio_16_y18]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_16_y18]

set_property PACKAGE_PIN Y6 [get_ports gpio_17_y19]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_17_y19]

set_property PACKAGE_PIN C20 [get_ports gpio_18_c20]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_18_c20]

set_property PACKAGE_PIN W6 [get_ports gpio_19_w6]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_19_w6]

set_property PACKAGE_PIN Y7 [get_ports gpio_20_u18]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_20_u18]

set_property PACKAGE_PIN F20 [get_ports gpio_21_u19]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_21_u19]

set_property PACKAGE_PIN F19 [get_ports gpio_22_f19]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_22_f19]

set_property PACKAGE_PIN U19 [get_ports gpio_23_f20]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_23_f20]

set_property PACKAGE_PIN Y17 [get_ports gpio_24_y17]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_24_y17]

set_property PACKAGE_PIN B20 [get_ports gpio_25_b20]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_25_b20]

set_property PACKAGE_PIN B19 [get_ports gpio_26_b19]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_26_b19]

set_property PACKAGE_PIN A20 [get_ports gpio_27_a20]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_27_a20]

set_property PACKAGE_PIN Y9 [get_ports gpio_28_y9]
set_property IOSTANDARD LVCMOS33 [get_ports gpio_28_y9]

## ============================================================
## Pmod B test
## Pmod B uses the normal board manual mapping.
## ============================================================

set_property PACKAGE_PIN W14 [get_ports pmodb_p1]
set_property IOSTANDARD LVCMOS33 [get_ports pmodb_p1]

set_property PACKAGE_PIN Y14 [get_ports pmodb_p2]
set_property IOSTANDARD LVCMOS33 [get_ports pmodb_p2]

set_property PACKAGE_PIN T11 [get_ports pmodb_p3]
set_property IOSTANDARD LVCMOS33 [get_ports pmodb_p3]

set_property PACKAGE_PIN T10 [get_ports pmodb_p4]
set_property IOSTANDARD LVCMOS33 [get_ports pmodb_p4]

set_property PACKAGE_PIN V16 [get_ports pmodb_p7]
set_property IOSTANDARD LVCMOS33 [get_ports pmodb_p7]

set_property PACKAGE_PIN W16 [get_ports pmodb_p8]
set_property IOSTANDARD LVCMOS33 [get_ports pmodb_p8]

set_property PACKAGE_PIN V12 [get_ports pmodb_p9]
set_property IOSTANDARD LVCMOS33 [get_ports pmodb_p9]

set_property PACKAGE_PIN W13 [get_ports pmodb_p10]
set_property IOSTANDARD LVCMOS33 [get_ports pmodb_p10]

## ============================================================
## Arduino J4 UART pin test
## AR0 / J4 pin1 / T14 -> 37 kHz
## AR1 / J4 pin2 / U12 -> 38 kHz
## ============================================================

set_property PACKAGE_PIN T14 [get_ports ar_uart_rx_test]
set_property IOSTANDARD LVCMOS33 [get_ports ar_uart_rx_test]

set_property PACKAGE_PIN U12 [get_ports ar_uart_tx_test]
set_property IOSTANDARD LVCMOS33 [get_ports ar_uart_tx_test]
