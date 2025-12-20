set name axi_clock_converter_dramslim

create_ip -name axi_clock_converter -vendor xilinx.com -library ip -module_name $name

set_property -dict [list \
    CONFIG.ADDR_WIDTH {64} \
    CONFIG.PROTOCOL {AXI4} \
    CONFIG.ACLK_ASYNC {1} \
    CONFIG.ID_WIDTH {16} \
    CONFIG.DATA_WIDTH {64} \
] [get_ips $name]

generate_target all [get_files [get_property IP_FILE [get_ips $name]]]
synth_ip [get_ips $name] 
