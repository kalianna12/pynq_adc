set_property PACKAGE_PIN H16 [get_ports clk_125m]
set_property IOSTANDARD LVCMOS33 [get_ports clk_125m]
create_clock -period 8.000 -name clk_125m [get_ports clk_125m]

set_property PACKAGE_PIN T14 [get_ports uart_rx]
set_property IOSTANDARD LVCMOS33 [get_ports uart_rx]

set_property PACKAGE_PIN U12 [get_ports uart_tx]
set_property IOSTANDARD LVCMOS33 [get_ports uart_tx]

set_property PACKAGE_PIN W14 [get_ports p4_spi_mosi]
set_property IOSTANDARD LVCMOS33 [get_ports p4_spi_mosi]

set_property PACKAGE_PIN Y14 [get_ports p4_spi_miso]
set_property IOSTANDARD LVCMOS33 [get_ports p4_spi_miso]

set_property PACKAGE_PIN T11 [get_ports p4_spi_sclk]
set_property IOSTANDARD LVCMOS33 [get_ports p4_spi_sclk]

set_property PACKAGE_PIN T10 [get_ports p4_spi_cs_n]
set_property IOSTANDARD LVCMOS33 [get_ports p4_spi_cs_n]
