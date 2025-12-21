set name clk_wiz_0_firesim

create_ip -name clk_wiz -vendor xilinx.com -library ip -module_name $name

set_property -dict [list \
    CONFIG.PRIM_IN_FREQ {250} \
    CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {16} \
] [get_ips $name]

generate_target all [get_files [get_property IP_FILE [get_ips $name]]]
synth_ip [get_ips $name]
