PROJECT = gen_ip

FPGA_PART ?= xcvu47p-fsvh2892-2-e

IP_TCL_FILES += axi_clock_converter_ocl.tcl
IP_TCL_FILES += axi_clock_converter_dramslim.tcl
IP_TCL_FILES += axi_dwidth_converter_512_64.tcl
IP_TCL_FILES += clk_wiz_0_firesim.tcl

all: gen_ip.tcl
	vivado -mode batch -source gen_ip.tcl -nojournal 

gen_ip.tcl: Makefile ${IP_TCL_FILES}
	echo "create_project -force -part $(FPGA_PART) -in_memory" > $@
	for x in $(IP_TCL_FILES); do echo "source $$x" >> $@; done

clean:
	rm -fr .gen/
