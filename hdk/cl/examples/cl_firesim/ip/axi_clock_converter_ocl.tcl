create_ip -name axi_clock_converter -vendor xilinx.com -library ip -module_name axi_clock_converter_ocl

set_property -dict [list \
    CONFIG.ADDR_WIDTH {32} \
    CONFIG.PROTOCOL {AXI4LITE} \
    CONFIG.ACLK_ASYNC {1} \
] [get_ips axi_clock_converter_ocl]

generate_target all [get_files [get_property IP_FILE [get_ips axi_clock_converter_ocl]]]
synth_ip [get_ips axi_clock_converter_ocl] 
