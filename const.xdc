
set_property PACKAGE_PIN U18 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]

create_clock -period 20.000 -name clk_i -waveform {0.000 10.000} [get_ports clk]

set_property PACKAGE_PIN R19 [get_ports out_pin]
set_property IOSTANDARD LVCMOS33 [get_ports out_pin]
