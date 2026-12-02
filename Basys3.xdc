# Clock signal (100 MHz)
set_property PACKAGE_PIN W5 [get_ports clk]							
	set_property IOSTANDARD LVCMOS33 [get_ports clk]
	create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports clk]

# Switches (Inputs)
set_property PACKAGE_PIN V17 [get_ports left]					
	set_property IOSTANDARD LVCMOS33 [get_ports left]
set_property PACKAGE_PIN V16 [get_ports right]					
	set_property IOSTANDARD LVCMOS33 [get_ports right]
set_property PACKAGE_PIN W16 [get_ports haz]					
	set_property IOSTANDARD LVCMOS33 [get_ports haz]

# Button (Reset) - Center Button
set_property PACKAGE_PIN U18 [get_ports reset]						
	set_property IOSTANDARD LVCMOS33 [get_ports reset]

# LEDs (Outputs)
# Right tail lights growing outward to the right (RA=LED2, RB=LED1, RC=LED0)
set_property PACKAGE_PIN U19 [get_ports ra]					
	set_property IOSTANDARD LVCMOS33 [get_ports ra]
set_property PACKAGE_PIN E19 [get_ports rb]					
	set_property IOSTANDARD LVCMOS33 [get_ports rb]
set_property PACKAGE_PIN U16 [get_ports rc]					
	set_property IOSTANDARD LVCMOS33 [get_ports rc]

# Left tail lights growing outward to the left (LA=LED13, LB=LED14, LC=LED15)
set_property PACKAGE_PIN N3 [get_ports la]					
	set_property IOSTANDARD LVCMOS33 [get_ports la]
set_property PACKAGE_PIN P1 [get_ports lb]					
	set_property IOSTANDARD LVCMOS33 [get_ports lb]
set_property PACKAGE_PIN L1 [get_ports lc]					
	set_property IOSTANDARD LVCMOS33 [get_ports lc]
