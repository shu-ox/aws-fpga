set name axi_dwidth_converter_512_64

create_ip -name axi_dwidth_converter -vendor xilinx.com -library ip -module_name $name

set_property -dict [list \
    CONFIG.ADDR_WIDTH {64} \
    CONFIG.PROTOCOL {AXI4} \
    CONFIG.FIFO_MODE {1} \
    CONFIG.MAX_SPLIT_BEATS {16} \
    CONFIG.SI_ID_WIDTH {16} \
    CONFIG.SI_DATA_WIDTH {64} \
    CONFIG.MI_DATA_WIDTH {512} \
] [get_ips $name]

generate_target all [get_files [get_property IP_FILE [get_ips $name]]]
synth_ip [get_ips $name] 
