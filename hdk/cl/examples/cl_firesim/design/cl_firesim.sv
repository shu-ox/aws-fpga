// ============================================================================
// Amazon FPGA Hardware Development Kit
//
// Copyright 2024 Amazon.com, Inc. or its affiliates. All Rights Reserved.
//
// Licensed under the Amazon Software License (the "License"). You may not use
// this file except in compliance with the License. A copy of the License is
// located at
//
//    http://aws.amazon.com/asl/
//
// or in the "license" file accompanying this file. This file is distributed on
// an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, express or
// implied. See the License for the specific language governing permissions and
// limitations under the License.
// ============================================================================


//====================================================================================
// Top level module file for CL_TEMPLATE
//====================================================================================

module cl_firesim
    #(
      parameter EN_DDR = 1,
      parameter EN_HBM = 0
    )
    (
      `include "cl_ports.vh"
    );

`include "cl_id_defines.vh" // CL ID defines required for all examples
`include "cl_firesim_defines.vh"

  logic [31:0] ocl_cc_awaddr;
  logic [2:0]  ocl_cc_awprot;
  logic        ocl_cc_awvalid;
  logic        ocl_cc_awready;
  logic [31:0] ocl_cc_wdata;
  logic [3:0]  ocl_cc_wstrb;
  logic        ocl_cc_wvalid;
  logic        ocl_cc_wready;
  logic [1:0]  ocl_cc_bresp;
  logic        ocl_cc_bvalid;
  logic        ocl_cc_bready;
  logic [31:0] ocl_cc_araddr;
  logic [2:0]  ocl_cc_arprot;
  logic        ocl_cc_arvalid;
  logic        ocl_cc_arready;
  logic [31:0] ocl_cc_rdata;
  logic [1:0]  ocl_cc_rresp;
  logic        ocl_cc_rvalid;
  logic        ocl_cc_rready;

  logic [5:0]  firesim_dma_bid;
  logic [5:0]  firesim_dma_rid;
  logic        firesim_dma_ruser;

  logic [15:0] fsim_ddr_awid;
  logic [33:0] fsim_ddr_awaddr;
  logic [7:0]  fsim_ddr_awlen;
  logic [2:0]  fsim_ddr_awsize;
  logic [1:0]  fsim_ddr_awburst;
  logic        fsim_ddr_awlock;
  logic [3:0]  fsim_ddr_awcache;
  logic [2:0]  fsim_ddr_awprot;
  logic [3:0]  fsim_ddr_awqos;
  logic        fsim_ddr_awvalid;
  logic        fsim_ddr_awready;
  logic [63:0] fsim_ddr_wdata;
  logic [7:0]  fsim_ddr_wstrb;
  logic        fsim_ddr_wlast;
  logic        fsim_ddr_wvalid;
  logic        fsim_ddr_wready;
  logic        fsim_ddr_bready;
  logic [15:0] fsim_ddr_bid;
  logic [1:0]  fsim_ddr_bresp;
  logic        fsim_ddr_bvalid;
  logic [15:0] fsim_ddr_arid;
  logic [33:0] fsim_ddr_araddr;
  logic [7:0]  fsim_ddr_arlen;
  logic [2:0]  fsim_ddr_arsize;
  logic [1:0]  fsim_ddr_arburst;
  logic        fsim_ddr_arlock;
  logic [3:0]  fsim_ddr_arcache;
  logic [2:0]  fsim_ddr_arprot;
  logic [3:0]  fsim_ddr_arqos;
  logic        fsim_ddr_arvalid;
  logic        fsim_ddr_arready;
  logic        fsim_ddr_rready;
  logic [15:0] fsim_ddr_rid;
  logic [63:0] fsim_ddr_rdata;
  logic [1:0]  fsim_ddr_rresp;
  logic        fsim_ddr_rlast;
  logic        fsim_ddr_rvalid;

  logic [15:0] dramslim_awid;
  logic [63:0] dramslim_awaddr;
  logic [7:0]  dramslim_awlen;
  logic [2:0]  dramslim_awsize;
  logic [1:0]  dramslim_awburst;
  logic [0:0]  dramslim_awlock;
  logic [3:0]  dramslim_awcache;
  logic [2:0]  dramslim_awprot;
  logic [3:0]  dramslim_awregion;
  logic [3:0]  dramslim_awqos;
  logic        dramslim_awvalid;
  logic        dramslim_awready;
  logic [63:0] dramslim_wdata;
  logic [7:0]  dramslim_wstrb;
  logic        dramslim_wlast;
  logic        dramslim_wvalid;
  logic        dramslim_wready;
  logic [15:0] dramslim_bid;
  logic [1:0]  dramslim_bresp;
  logic        dramslim_bvalid;
  logic        dramslim_bready;
  logic [15:0] dramslim_arid;
  logic [63:0] dramslim_araddr;
  logic [7:0]  dramslim_arlen;
  logic [2:0]  dramslim_arsize;
  logic [1:0]  dramslim_arburst;
  logic [0:0]  dramslim_arlock;
  logic [3:0]  dramslim_arcache;
  logic [2:0]  dramslim_arprot;
  logic [3:0]  dramslim_arregion;
  logic [3:0]  dramslim_arqos;
  logic        dramslim_arvalid;
  logic        dramslim_arready;
  logic [15:0] dramslim_rid;
  logic [63:0] dramslim_rdata;
  logic [1:0]  dramslim_rresp;
  logic        dramslim_rlast;
  logic        dramslim_rvalid;
  logic        dramslim_rready;

  logic [63:0]  ddr_axi_awaddr;
  logic [7:0]   ddr_axi_awlen;
  logic [2:0]   ddr_axi_awsize;
  logic [1:0]   ddr_axi_awburst;
  logic [0:0]   ddr_axi_awlock;
  logic [3:0]   ddr_axi_awcache;
  logic [2:0]   ddr_axi_awprot;
  logic [3:0]   ddr_axi_awregion;
  logic [3:0]   ddr_axi_awqos;
  logic         ddr_axi_awvalid;
  logic         ddr_axi_awready;
  logic [511:0] ddr_axi_wdata;
  logic [63:0]  ddr_axi_wstrb;
  logic         ddr_axi_wlast;
  logic         ddr_axi_wvalid;
  logic         ddr_axi_wready;
  logic [1:0]   ddr_axi_bresp;
  logic         ddr_axi_bvalid;
  logic         ddr_axi_bready;
  logic [63:0]  ddr_axi_araddr;
  logic [7:0]   ddr_axi_arlen;
  logic [2:0]   ddr_axi_arsize;
  logic [1:0]   ddr_axi_arburst;
  logic [0:0]   ddr_axi_arlock;
  logic [3:0]   ddr_axi_arcache;
  logic [2:0]   ddr_axi_arprot;
  logic [3:0]   ddr_axi_arregion;
  logic [3:0]   ddr_axi_arqos;
  logic         ddr_axi_arvalid;
  logic         ddr_axi_arready;
  logic [511:0] ddr_axi_rdata;
  logic [1:0]   ddr_axi_rresp;
  logic         ddr_axi_rlast;
  logic         ddr_axi_rvalid;
  logic         ddr_axi_rready;

  assign cl_sh_dma_pcis_bid = {10'b0, firesim_dma_bid};
  assign cl_sh_dma_pcis_rid = {10'b0, firesim_dma_rid};
  assign cl_sh_dma_pcis_ruser = {63'b0, firesim_dma_ruser};


//=============================================================================
// GLOBALS
//=============================================================================

  always_comb begin
     cl_sh_status0     = 'b0;
     cl_sh_status1     = 'b0;
     cl_sh_status2     = 'b0;
     cl_sh_id0         = `CL_SH_ID0;
     cl_sh_id1         = `CL_SH_ID1;
     cl_sh_status_vled = 'b0;
     cl_sh_dma_wr_full = 'b0;
     cl_sh_dma_rd_full = 'b0;
  end


//=============================================================================
// PCIM
//=============================================================================

  // Cause Protocol Violations
  always_comb begin
    cl_sh_pcim_awaddr  = 'b0;
    cl_sh_pcim_awsize  = 'b0;
    cl_sh_pcim_awburst = 'b0;
    cl_sh_pcim_awvalid = 'b0;

    cl_sh_pcim_wdata   = 'b0;
    cl_sh_pcim_wstrb   = 'b0;
    cl_sh_pcim_wlast   = 'b0;
    cl_sh_pcim_wvalid  = 'b0;

    cl_sh_pcim_araddr  = 'b0;
    cl_sh_pcim_arsize  = 'b0;
    cl_sh_pcim_arburst = 'b0;
    cl_sh_pcim_arvalid = 'b0;
  end

  // Remaining CL Output Ports
  always_comb begin
    cl_sh_pcim_awid    = 'b0;
    cl_sh_pcim_awlen   = 'b0;
    cl_sh_pcim_awcache = 'b0;
    cl_sh_pcim_awlock  = 'b0;
    cl_sh_pcim_awprot  = 'b0;
    cl_sh_pcim_awqos   = 'b0;
    cl_sh_pcim_awuser  = 'b0;

    cl_sh_pcim_wid     = 'b0;
    cl_sh_pcim_wuser   = 'b0;

    cl_sh_pcim_arid    = 'b0;
    cl_sh_pcim_arlen   = 'b0;
    cl_sh_pcim_arcache = 'b0;
    cl_sh_pcim_arlock  = 'b0;
    cl_sh_pcim_arprot  = 'b0;
    cl_sh_pcim_arqos   = 'b0;
    cl_sh_pcim_aruser  = 'b0;

    cl_sh_pcim_rready  = 'b0;
  end

(* dont_touch = "true" *) logic firesim_internal_clock;
(* dont_touch = "true" *) logic rst_firesim_n_sync;

logic pre_sync_rst_n_firesim;

clk_wiz_0_firesim firesim_clocking (
  .clk_out1  (firesim_internal_clock),
  .reset     (!rst_main_n),
  .locked    (),
  .clk_in1   (clk_main_a0)            // 250Mhz
);

always_ff @(negedge rst_main_n or posedge firesim_internal_clock) begin
  if (!rst_main_n) begin
    pre_sync_rst_n_firesim <= 1'b0;
    rst_firesim_n_sync     <= 1'b0;
  end
  else begin
    pre_sync_rst_n_firesim <= 1'b1;
    rst_firesim_n_sync     <= pre_sync_rst_n_firesim;
  end
end

//=============================================================================
// FIRESIM INTEGRATION
//=============================================================================

  axi_clock_converter_ocl AXI_CLOCK_CONVERTER_OCL (
    .s_axi_aclk     (clk_main_a0   ),
    .s_axi_aresetn  (rst_main_n    ),
    .s_axi_awaddr   (ocl_cl_awaddr ),
    .s_axi_awprot   (3'b000        ),
    .s_axi_awvalid  (ocl_cl_awvalid),
    .s_axi_awready  (cl_ocl_awready),
    .s_axi_wdata    (ocl_cl_wdata  ),
    .s_axi_wstrb    (ocl_cl_wstrb  ),
    .s_axi_wvalid   (ocl_cl_wvalid ),
    .s_axi_wready   (cl_ocl_wready ),
    .s_axi_bresp    (cl_ocl_bresp  ),
    .s_axi_bvalid   (cl_ocl_bvalid ),
    .s_axi_bready   (ocl_cl_bready ),
    .s_axi_araddr   (ocl_cl_araddr ),
    .s_axi_arprot   (3'b000        ),
    .s_axi_arvalid  (ocl_cl_arvalid),
    .s_axi_arready  (cl_ocl_arready),
    .s_axi_rdata    (cl_ocl_rdata  ),
    .s_axi_rresp    (cl_ocl_rresp  ),
    .s_axi_rvalid   (cl_ocl_rvalid ),
    .s_axi_rready   (ocl_cl_rready ),
    .m_axi_aclk     (firesim_internal_clock ),
    .m_axi_aresetn  (rst_firesim_n_sync     ),
    .m_axi_awaddr   (ocl_cc_awaddr ),
    .m_axi_awprot   (ocl_cc_awprot ),
    .m_axi_awvalid  (ocl_cc_awvalid),
    .m_axi_awready  (ocl_cc_awready),
    .m_axi_wdata    (ocl_cc_wdata  ),
    .m_axi_wstrb    (ocl_cc_wstrb  ),
    .m_axi_wvalid   (ocl_cc_wvalid ),
    .m_axi_wready   (ocl_cc_wready ),
    .m_axi_bresp    (ocl_cc_bresp  ),
    .m_axi_bvalid   (ocl_cc_bvalid ),
    .m_axi_bready   (ocl_cc_bready ),
    .m_axi_araddr   (ocl_cc_araddr ),
    .m_axi_arprot   (ocl_cc_arprot ),
    .m_axi_arvalid  (ocl_cc_arvalid),
    .m_axi_arready  (ocl_cc_arready),
    .m_axi_rdata    (ocl_cc_rdata  ),
    .m_axi_rresp    (ocl_cc_rresp  ),
    .m_axi_rvalid   (ocl_cc_rvalid ),
    .m_axi_rready   (ocl_cc_rready )
  );

  F1Shim firesim_top (
    .clock                 (firesim_internal_clock),
    .reset                 (~rst_firesim_n_sync   ),

    .io_master_aw_ready     (ocl_cc_awready       ),
    .io_master_aw_valid     (ocl_cc_awvalid       ),
    .io_master_aw_bits_addr (ocl_cc_awaddr[24:0]  ),
    .io_master_aw_bits_len  (8'h0                 ),
    .io_master_aw_bits_size (3'h2                 ),
    .io_master_aw_bits_burst(2'h1                 ),
    .io_master_aw_bits_lock (1'h0                 ),
    .io_master_aw_bits_cache(4'h0                 ),
    .io_master_aw_bits_prot (ocl_cc_awprot        ),
    .io_master_aw_bits_qos  (4'h0                 ),
    .io_master_aw_bits_region(4'h0                ),
    .io_master_aw_bits_id   (12'h0                ),
    .io_master_aw_bits_user (1'h0                 ),

    .io_master_w_ready      (ocl_cc_wready        ),
    .io_master_w_valid      (ocl_cc_wvalid        ),
    .io_master_w_bits_data  (ocl_cc_wdata         ),
    .io_master_w_bits_last  (1'h1                 ),
    .io_master_w_bits_id    (12'h0                ),
    .io_master_w_bits_strb  (ocl_cc_wstrb         ),
    .io_master_w_bits_user  (1'h0                 ),

    .io_master_b_ready      (ocl_cc_bready        ),
    .io_master_b_valid      (ocl_cc_bvalid        ),
    .io_master_b_bits_resp  (ocl_cc_bresp         ),
    .io_master_b_bits_id    (                     ),
    .io_master_b_bits_user  (                     ),

    .io_master_ar_ready     (ocl_cc_arready       ),
    .io_master_ar_valid     (ocl_cc_arvalid       ),
    .io_master_ar_bits_addr (ocl_cc_araddr[24:0]  ),
    .io_master_ar_bits_len  (8'h0                 ),
    .io_master_ar_bits_size (3'h2                 ),
    .io_master_ar_bits_burst(2'h1                 ),
    .io_master_ar_bits_lock (1'h0                 ),
    .io_master_ar_bits_cache(4'h0                 ),
    .io_master_ar_bits_prot (ocl_cc_arprot        ),
    .io_master_ar_bits_qos  (4'h0                 ),
    .io_master_ar_bits_region(4'h0                ),
    .io_master_ar_bits_id   (12'h0                ),
    .io_master_ar_bits_user (1'h0                 ),

    .io_master_r_ready      (ocl_cc_rready        ),
    .io_master_r_valid      (ocl_cc_rvalid        ),
    .io_master_r_bits_resp  (ocl_cc_rresp         ),
    .io_master_r_bits_data  (ocl_cc_rdata         ),
    .io_master_r_bits_last  (                     ),
    .io_master_r_bits_id    (                     ),
    .io_master_r_bits_user  (                     ),

    // DMA port - unused
    .io_dma_aw_ready        (),
    .io_dma_aw_valid        (),
    .io_dma_aw_bits_addr    (),
    .io_dma_aw_bits_len     (),
    .io_dma_aw_bits_size    (),
    .io_dma_aw_bits_burst   (),
    .io_dma_aw_bits_lock    (),
    .io_dma_aw_bits_cache   (),
    .io_dma_aw_bits_prot    (),
    .io_dma_aw_bits_qos     (),
    .io_dma_aw_bits_region  (),
    .io_dma_aw_bits_id      (),
    .io_dma_aw_bits_user    (),

    .io_dma_w_ready         (),
    .io_dma_w_valid         (),
    .io_dma_w_bits_data     (),
    .io_dma_w_bits_last     (),
    .io_dma_w_bits_id       (),
    .io_dma_w_bits_strb     (),
    .io_dma_w_bits_user     (),

    .io_dma_b_ready         (),
    .io_dma_b_valid         (),
    .io_dma_b_bits_resp     (),
    .io_dma_b_bits_id       (),
    .io_dma_b_bits_user     (),

    .io_dma_ar_ready        (),
    .io_dma_ar_valid        (),
    .io_dma_ar_bits_addr    (),
    .io_dma_ar_bits_len     (),
    .io_dma_ar_bits_size    (),
    .io_dma_ar_bits_burst   (),
    .io_dma_ar_bits_lock    (),
    .io_dma_ar_bits_cache   (),
    .io_dma_ar_bits_prot    (),
    .io_dma_ar_bits_qos     (),
    .io_dma_ar_bits_region  (),
    .io_dma_ar_bits_id      (),
    .io_dma_ar_bits_user    (),

    .io_dma_r_ready         (),
    .io_dma_r_valid         (),
    .io_dma_r_bits_resp     (),
    .io_dma_r_bits_data     (),
    .io_dma_r_bits_last     (),
    .io_dma_r_bits_id       (),
    .io_dma_r_bits_user     (),

    // DDR
    .io_slave_0_aw_ready    (fsim_ddr_awready     ),
    .io_slave_0_aw_valid    (fsim_ddr_awvalid     ),
    .io_slave_0_aw_bits_id  (fsim_ddr_awid        ),
    .io_slave_0_aw_bits_addr(fsim_ddr_awaddr      ),
    .io_slave_0_aw_bits_len (fsim_ddr_awlen       ),
    .io_slave_0_aw_bits_size(fsim_ddr_awsize      ),
    .io_slave_0_aw_bits_burst(fsim_ddr_awburst    ),
    .io_slave_0_aw_bits_lock(fsim_ddr_awlock      ),
    .io_slave_0_aw_bits_cache(fsim_ddr_awcache    ),
    .io_slave_0_aw_bits_prot(fsim_ddr_awprot      ),
    .io_slave_0_aw_bits_qos (fsim_ddr_awqos       ),

    .io_slave_0_w_ready     (fsim_ddr_wready      ),
    .io_slave_0_w_valid     (fsim_ddr_wvalid      ),
    .io_slave_0_w_bits_data (fsim_ddr_wdata       ),
    .io_slave_0_w_bits_strb (fsim_ddr_wstrb       ),
    .io_slave_0_w_bits_last (fsim_ddr_wlast       ),

    .io_slave_0_b_ready     (fsim_ddr_bready      ),
    .io_slave_0_b_valid     (fsim_ddr_bvalid      ),
    .io_slave_0_b_bits_id   (fsim_ddr_bid         ),
    .io_slave_0_b_bits_resp (fsim_ddr_bresp       ),

    .io_slave_0_ar_ready    (fsim_ddr_arready     ),
    .io_slave_0_ar_valid    (fsim_ddr_arvalid     ),
    .io_slave_0_ar_bits_id  (fsim_ddr_arid        ),
    .io_slave_0_ar_bits_addr(fsim_ddr_araddr      ),
    .io_slave_0_ar_bits_len (fsim_ddr_arlen       ),
    .io_slave_0_ar_bits_size(fsim_ddr_arsize      ),
    .io_slave_0_ar_bits_burst(fsim_ddr_arburst    ),
    .io_slave_0_ar_bits_lock(fsim_ddr_arlock      ),
    .io_slave_0_ar_bits_cache(fsim_ddr_arcache    ),
    .io_slave_0_ar_bits_prot(fsim_ddr_arprot      ),
    .io_slave_0_ar_bits_qos (fsim_ddr_arqos       ),

    .io_slave_0_r_ready     (fsim_ddr_rready      ),
    .io_slave_0_r_valid     (fsim_ddr_rvalid      ),
    .io_slave_0_r_bits_id   (fsim_ddr_rid         ),
    .io_slave_0_r_bits_data (fsim_ddr_rdata       ),
    .io_slave_0_r_bits_resp (fsim_ddr_rresp       ),
    .io_slave_0_r_bits_last (fsim_ddr_rlast       )
  );

  axi_clock_converter_dramslim AXI_CLOCK_CONVERTER_DRAMSLIM (
    .s_axi_aclk     (firesim_internal_clock ),
    .s_axi_aresetn  (rst_firesim_n_sync     ),
    .s_axi_awid     (fsim_ddr_awid          ),
    .s_axi_awaddr   ({30'b0, fsim_ddr_awaddr}),
    .s_axi_awlen    (fsim_ddr_awlen         ),
    .s_axi_awsize   (fsim_ddr_awsize        ),
    .s_axi_awburst  (fsim_ddr_awburst       ),
    .s_axi_awlock   (fsim_ddr_awlock        ),
    .s_axi_awcache  (fsim_ddr_awcache       ),
    .s_axi_awprot   (fsim_ddr_awprot        ),
    .s_axi_awregion (4'b0                   ),
    .s_axi_awqos    (fsim_ddr_awqos         ),
    .s_axi_awvalid  (fsim_ddr_awvalid       ),
    .s_axi_awready  (fsim_ddr_awready       ),
    .s_axi_wdata    (fsim_ddr_wdata         ),
    .s_axi_wstrb    (fsim_ddr_wstrb         ),
    .s_axi_wlast    (fsim_ddr_wlast         ),
    .s_axi_wvalid   (fsim_ddr_wvalid        ),
    .s_axi_wready   (fsim_ddr_wready        ),
    .s_axi_bid      (fsim_ddr_bid           ),
    .s_axi_bresp    (fsim_ddr_bresp         ),
    .s_axi_bvalid   (fsim_ddr_bvalid        ),
    .s_axi_bready   (fsim_ddr_bready        ),
    .s_axi_arid     (fsim_ddr_arid          ),
    .s_axi_araddr   ({30'b0, fsim_ddr_araddr}),
    .s_axi_arlen    (fsim_ddr_arlen         ),
    .s_axi_arsize   (fsim_ddr_arsize        ),
    .s_axi_arburst  (fsim_ddr_arburst       ),
    .s_axi_arlock   (fsim_ddr_arlock        ),
    .s_axi_arcache  (fsim_ddr_arcache       ),
    .s_axi_arprot   (fsim_ddr_arprot        ),
    .s_axi_arregion (4'b0                   ),
    .s_axi_arqos    (fsim_ddr_arqos         ),
    .s_axi_arvalid  (fsim_ddr_arvalid       ),
    .s_axi_arready  (fsim_ddr_arready       ),
    .s_axi_rid      (fsim_ddr_rid           ),
    .s_axi_rdata    (fsim_ddr_rdata         ),
    .s_axi_rresp    (fsim_ddr_rresp         ),
    .s_axi_rlast    (fsim_ddr_rlast         ),
    .s_axi_rvalid   (fsim_ddr_rvalid        ),
    .s_axi_rready   (fsim_ddr_rready        ),
    .m_axi_aclk     (clk_main_a0            ),
    .m_axi_aresetn  (rst_main_n             ),
    .m_axi_awid     (dramslim_awid          ),
    .m_axi_awaddr   (dramslim_awaddr        ),
    .m_axi_awlen    (dramslim_awlen         ),
    .m_axi_awsize   (dramslim_awsize        ),
    .m_axi_awburst  (dramslim_awburst       ),
    .m_axi_awlock   (dramslim_awlock        ),
    .m_axi_awcache  (dramslim_awcache       ),
    .m_axi_awprot   (dramslim_awprot        ),
    .m_axi_awregion (dramslim_awregion      ),
    .m_axi_awqos    (dramslim_awqos         ),
    .m_axi_awvalid  (dramslim_awvalid       ),
    .m_axi_awready  (dramslim_awready       ),
    .m_axi_wdata    (dramslim_wdata         ),
    .m_axi_wstrb    (dramslim_wstrb         ),
    .m_axi_wlast    (dramslim_wlast         ),
    .m_axi_wvalid   (dramslim_wvalid        ),
    .m_axi_wready   (dramslim_wready        ),
    .m_axi_bid      (dramslim_bid           ),
    .m_axi_bresp    (dramslim_bresp         ),
    .m_axi_bvalid   (dramslim_bvalid        ),
    .m_axi_bready   (dramslim_bready        ),
    .m_axi_arid     (dramslim_arid          ),
    .m_axi_araddr   (dramslim_araddr        ),
    .m_axi_arlen    (dramslim_arlen         ),
    .m_axi_arsize   (dramslim_arsize        ),
    .m_axi_arburst  (dramslim_arburst       ),
    .m_axi_arlock   (dramslim_arlock        ),
    .m_axi_arcache  (dramslim_arcache       ),
    .m_axi_arprot   (dramslim_arprot        ),
    .m_axi_arregion (dramslim_arregion      ),
    .m_axi_arqos    (dramslim_arqos         ),
    .m_axi_arvalid  (dramslim_arvalid       ),
    .m_axi_arready  (dramslim_arready       ),
    .m_axi_rid      (dramslim_rid           ),
    .m_axi_rdata    (dramslim_rdata         ),
    .m_axi_rresp    (dramslim_rresp         ),
    .m_axi_rlast    (dramslim_rlast         ),
    .m_axi_rvalid   (dramslim_rvalid        ),
    .m_axi_rready   (dramslim_rready        )
  );

  axi_dwidth_converter_512_64 AXI_DWIDTH_CONVERTER_512_64 (
    .s_axi_aclk     (clk_main_a0       ),
    .s_axi_aresetn  (rst_main_n        ),
    .s_axi_awid     (dramslim_awid     ),
    .s_axi_awaddr   (dramslim_awaddr   ),
    .s_axi_awlen    (dramslim_awlen    ),
    .s_axi_awsize   (dramslim_awsize   ),
    .s_axi_awburst  (dramslim_awburst  ),
    .s_axi_awlock   (dramslim_awlock   ),
    .s_axi_awcache  (dramslim_awcache  ),
    .s_axi_awprot   (dramslim_awprot   ),
    .s_axi_awregion (dramslim_awregion ),
    .s_axi_awqos    (dramslim_awqos    ),
    .s_axi_awvalid  (dramslim_awvalid  ),
    .s_axi_awready  (dramslim_awready  ),
    .s_axi_wdata    (dramslim_wdata    ),
    .s_axi_wstrb    (dramslim_wstrb    ),
    .s_axi_wlast    (dramslim_wlast    ),
    .s_axi_wvalid   (dramslim_wvalid   ),
    .s_axi_wready   (dramslim_wready   ),
    .s_axi_bid      (dramslim_bid      ),
    .s_axi_bresp    (dramslim_bresp    ),
    .s_axi_bvalid   (dramslim_bvalid   ),
    .s_axi_bready   (dramslim_bready   ),
    .s_axi_arid     (dramslim_arid     ),
    .s_axi_araddr   (dramslim_araddr   ),
    .s_axi_arlen    (dramslim_arlen    ),
    .s_axi_arsize   (dramslim_arsize   ),
    .s_axi_arburst  (dramslim_arburst  ),
    .s_axi_arlock   (dramslim_arlock   ),
    .s_axi_arcache  (dramslim_arcache  ),
    .s_axi_arprot   (dramslim_arprot   ),
    .s_axi_arregion (dramslim_arregion ),
    .s_axi_arqos    (dramslim_arqos    ),
    .s_axi_arvalid  (dramslim_arvalid  ),
    .s_axi_arready  (dramslim_arready  ),
    .s_axi_rid      (dramslim_rid      ),
    .s_axi_rdata    (dramslim_rdata    ),
    .s_axi_rresp    (dramslim_rresp    ),
    .s_axi_rlast    (dramslim_rlast    ),
    .s_axi_rvalid   (dramslim_rvalid   ),
    .s_axi_rready   (dramslim_rready   ),
    .m_axi_awaddr   (ddr_axi_awaddr    ),
    .m_axi_awlen    (ddr_axi_awlen     ),
    .m_axi_awsize   (ddr_axi_awsize    ),
    .m_axi_awburst  (ddr_axi_awburst   ),
    .m_axi_awlock   (ddr_axi_awlock    ),
    .m_axi_awcache  (ddr_axi_awcache   ),
    .m_axi_awprot   (ddr_axi_awprot    ),
    .m_axi_awregion (ddr_axi_awregion  ),
    .m_axi_awqos    (ddr_axi_awqos     ),
    .m_axi_awvalid  (ddr_axi_awvalid   ),
    .m_axi_awready  (ddr_axi_awready   ),
    .m_axi_wdata    (ddr_axi_wdata     ),
    .m_axi_wstrb    (ddr_axi_wstrb     ),
    .m_axi_wlast    (ddr_axi_wlast     ),
    .m_axi_wvalid   (ddr_axi_wvalid    ),
    .m_axi_wready   (ddr_axi_wready    ),
    .m_axi_bresp    (ddr_axi_bresp     ),
    .m_axi_bvalid   (ddr_axi_bvalid    ),
    .m_axi_bready   (ddr_axi_bready    ),
    .m_axi_araddr   (ddr_axi_araddr    ),
    .m_axi_arlen    (ddr_axi_arlen     ),
    .m_axi_arsize   (ddr_axi_arsize    ),
    .m_axi_arburst  (ddr_axi_arburst   ),
    .m_axi_arlock   (ddr_axi_arlock    ),
    .m_axi_arcache  (ddr_axi_arcache   ),
    .m_axi_arprot   (ddr_axi_arprot    ),
    .m_axi_arregion (ddr_axi_arregion  ),
    .m_axi_arqos    (ddr_axi_arqos     ),
    .m_axi_arvalid  (ddr_axi_arvalid   ),
    .m_axi_arready  (ddr_axi_arready   ),
    .m_axi_rdata    (ddr_axi_rdata     ),
    .m_axi_rresp    (ddr_axi_rresp     ),
    .m_axi_rlast    (ddr_axi_rlast     ),
    .m_axi_rvalid   (ddr_axi_rvalid    ),
    .m_axi_rready   (ddr_axi_rready    )
  );

//=============================================================================
// SDA
//=============================================================================

  // Cause Protocol Violations
  always_comb begin
    cl_sda_bresp   = 'b0;
    cl_sda_rresp   = 'b0;
    cl_sda_rvalid  = 'b0;
  end

  // Remaining CL Output Ports
  always_comb begin
    cl_sda_awready = 'b0;
    cl_sda_wready  = 'b0;

    cl_sda_bvalid = 'b0;

    cl_sda_arready = 'b0;

    cl_sda_rdata   = 'b0;
  end

//=============================================================================
// SH_DDR
//=============================================================================

   sh_ddr
     #(
       .DDR_PRESENT (EN_DDR)
       )
   SH_DDR
     (
      .clk                       (clk_main_a0 ),
      .rst_n                     (rst_main_n  ),
      .stat_clk                  (clk_main_a0 ),
      .stat_rst_n                (rst_main_n  ),
      .CLK_DIMM_DP               (CLK_DIMM_DP ),
      .CLK_DIMM_DN               (CLK_DIMM_DN ),
      .M_ACT_N                   (M_ACT_N     ),
      .M_MA                      (M_MA        ),
      .M_BA                      (M_BA        ),
      .M_BG                      (M_BG        ),
      .M_CKE                     (M_CKE       ),
      .M_ODT                     (M_ODT       ),
      .M_CS_N                    (M_CS_N      ),
      .M_CLK_DN                  (M_CLK_DN    ),
      .M_CLK_DP                  (M_CLK_DP    ),
      .M_PAR                     (M_PAR       ),
      .M_DQ                      (M_DQ        ),
      .M_ECC                     (M_ECC       ),
      .M_DQS_DP                  (M_DQS_DP    ),
      .M_DQS_DN                  (M_DQS_DN    ),
      .cl_RST_DIMM_N             (RST_DIMM_N  ),
      .cl_sh_ddr_axi_awid        ('0          ),
      .cl_sh_ddr_axi_awaddr      (ddr_axi_awaddr),
      .cl_sh_ddr_axi_awlen       (ddr_axi_awlen),
      .cl_sh_ddr_axi_awsize      (ddr_axi_awsize),
      .cl_sh_ddr_axi_awvalid     (ddr_axi_awvalid),
      .cl_sh_ddr_axi_awburst     (ddr_axi_awburst),
      .cl_sh_ddr_axi_awuser      (1'b0        ),
      .cl_sh_ddr_axi_awready     (ddr_axi_awready),
      .cl_sh_ddr_axi_wdata       (ddr_axi_wdata),
      .cl_sh_ddr_axi_wstrb       (ddr_axi_wstrb),
      .cl_sh_ddr_axi_wlast       (ddr_axi_wlast),
      .cl_sh_ddr_axi_wvalid      (ddr_axi_wvalid),
      .cl_sh_ddr_axi_wready      (ddr_axi_wready),
      .cl_sh_ddr_axi_bid         (            ),
      .cl_sh_ddr_axi_bresp       (ddr_axi_bresp),
      .cl_sh_ddr_axi_bvalid      (ddr_axi_bvalid),
      .cl_sh_ddr_axi_bready      (ddr_axi_bready),
      .cl_sh_ddr_axi_arid        ('0          ),
      .cl_sh_ddr_axi_araddr      (ddr_axi_araddr),
      .cl_sh_ddr_axi_arlen       (ddr_axi_arlen),
      .cl_sh_ddr_axi_arsize      (ddr_axi_arsize),
      .cl_sh_ddr_axi_arvalid     (ddr_axi_arvalid),
      .cl_sh_ddr_axi_arburst     (ddr_axi_arburst),
      .cl_sh_ddr_axi_aruser      (1'b0        ),
      .cl_sh_ddr_axi_arready     (ddr_axi_arready),
      .cl_sh_ddr_axi_rid         (            ),
      .cl_sh_ddr_axi_rdata       (ddr_axi_rdata),
      .cl_sh_ddr_axi_rresp       (ddr_axi_rresp),
      .cl_sh_ddr_axi_rlast       (ddr_axi_rlast),
      .cl_sh_ddr_axi_rvalid      (ddr_axi_rvalid),
      .cl_sh_ddr_axi_rready      (ddr_axi_rready),
      .sh_ddr_stat_bus_addr      (sh_cl_ddr_stat_addr),
      .sh_ddr_stat_bus_wdata     (sh_cl_ddr_stat_wdata),
      .sh_ddr_stat_bus_wr        (sh_cl_ddr_stat_wr),
      .sh_ddr_stat_bus_rd        (sh_cl_ddr_stat_rd),
      .sh_ddr_stat_bus_ack       (cl_sh_ddr_stat_ack),
      .sh_ddr_stat_bus_rdata     (cl_sh_ddr_stat_rdata),
      .ddr_sh_stat_int           (cl_sh_ddr_stat_int),
      .sh_cl_ddr_is_ready        (            )
      );

//=============================================================================
// USER-DEFIEND INTERRUPTS
//=============================================================================

  always_comb begin
    cl_sh_apppf_irq_req = 'b0;
  end

//=============================================================================
// VIRTUAL JTAG
//=============================================================================
`ifndef DISABLE_VJTAG_DEBUG
 cl_debug_bridge CL_DEBUG_BRIDGE (
      .clk                     (clk_main_a0),
      .S_BSCAN_drck            (drck       ),
      .S_BSCAN_shift           (shift      ),
      .S_BSCAN_tdi             (tdi        ),
      .S_BSCAN_update          (update     ),
      .S_BSCAN_sel             (sel        ),
      .S_BSCAN_tdo             (tdo        ),
      .S_BSCAN_tms             (tms        ),
      .S_BSCAN_tck             (tck        ),
      .S_BSCAN_runtest         (runtest    ),
      .S_BSCAN_reset           (reset      ),
      .S_BSCAN_capture         (capture    ),
      .S_BSCAN_bscanid_en      (bscanid_en )
   );

  ila_1 CL_OCL_DBG (
                   .clk    (firesim_internal_clock),
                   .probe0 (ocl_cc_awvalid),
                   .probe1 ({32'b0, ocl_cc_awaddr}),
                   .probe2 (2'b0),
                   .probe3 (ocl_cc_awready),
                   .probe4 (ocl_cc_wvalid),
                   .probe5 ({60'b0, ocl_cc_wstrb}),
                   .probe6 (ocl_cc_wvalid),
                   .probe7 (ocl_cc_wready),
                   .probe8 (1'b0),
                   .probe9 (1'b0),
                   .probe10 ({480'b0, ocl_cc_wdata}),
                   .probe11 (1'b0),
                   .probe12 (ocl_cc_arready),
                   .probe13 (2'b0),
                   .probe14 ({480'b0, ocl_cc_rdata}),
                   .probe15 ({32'b0, ocl_cc_araddr}),
                   .probe16 (ocl_cc_arvalid),
                   .probe17 (3'b0),
                   .probe18 (3'b0),
                   .probe19 (16'b0),
                   .probe20 (16'b0),
                   .probe21 (8'b0),
                   .probe22 (ocl_cc_rvalid),
                   .probe23 (3'b0),
                   .probe24 (ocl_cc_rresp),
                   .probe25 (16'b0),
                   .probe26 (ocl_cc_rvalid),
                   .probe27 (8'b0),
                   .probe28 (3'b0),
                   .probe29 (ocl_cc_bresp),
                   .probe30 (ocl_cc_rready),
                   .probe31 (4'b0),
                   .probe32 (4'b0),
                   .probe33 (4'b0),
                   .probe34 (4'b0),
                   .probe35 (ocl_cc_bvalid),
                   .probe36 (4'b0),
                   .probe37 (4'b0),
                   .probe38 (16'b0),
                   .probe39 (ocl_cc_bready),
                   .probe40 (1'b0),
                   .probe41 (1'b0),
                   .probe42 (1'b0),
                   .probe43 (1'b0)
                   );

  ila_1 CL_DDR_DBG (
                   .clk    (clk_main_a0),
                   .probe0 (ddr_axi_awvalid),
                   .probe1 (ddr_axi_awaddr),
                   .probe2 (2'b0),
                   .probe3 (ddr_axi_awready),
                   .probe4 (ddr_axi_wvalid),
                   .probe5 (ddr_axi_wstrb),
                   .probe6 (ddr_axi_wlast),
                   .probe7 (ddr_axi_wready),
                   .probe8 (1'b0),
                   .probe9 (1'b0),
                   .probe10 (ddr_axi_wdata),
                   .probe11 (1'b0),
                   .probe12 (ddr_axi_arready),
                   .probe13 (2'b0),
                   .probe14 (ddr_axi_rdata),
                   .probe15 (ddr_axi_araddr),
                   .probe16 (ddr_axi_arvalid),
                   .probe17 (3'b0),
                   .probe18 (3'b0),
                   .probe19 (16'b0),
                   .probe20 (16'b0),
                   .probe21 (ddr_axi_awlen),
                   .probe22 (ddr_axi_rlast),
                   .probe23 (3'b0),
                   .probe24 (ddr_axi_rresp),
                   .probe25 (16'b0),
                   .probe26 (ddr_axi_rvalid),
                   .probe27 (ddr_axi_arlen),
                   .probe28 (3'b0),
                   .probe29 (ddr_axi_bresp),
                   .probe30 (ddr_axi_rready),
                   .probe31 (4'b0),
                   .probe32 (4'b0),
                   .probe33 (4'b0),
                   .probe34 (4'b0),
                   .probe35 (ddr_axi_bvalid),
                   .probe36 (4'b0),
                   .probe37 (4'b0),
                   .probe38 (16'b0),
                   .probe39 (ddr_axi_bready),
                   .probe40 (1'b0),
                   .probe41 (1'b0),
                   .probe42 (1'b0),
                   .probe43 (1'b0)
                   );

`endif //  `ifndef DISABLE_VJTAG_DEBUG
//=============================================================================
// HBM MONITOR IO
//=============================================================================

  always_comb begin
    hbm_apb_paddr_1   = 'b0;
    hbm_apb_pprot_1   = 'b0;
    hbm_apb_psel_1    = 'b0;
    hbm_apb_penable_1 = 'b0;
    hbm_apb_pwrite_1  = 'b0;
    hbm_apb_pwdata_1  = 'b0;
    hbm_apb_pstrb_1   = 'b0;
    hbm_apb_pready_1  = 'b0;
    hbm_apb_prdata_1  = 'b0;
    hbm_apb_pslverr_1 = 'b0;

    hbm_apb_paddr_0   = 'b0;
    hbm_apb_pprot_0   = 'b0;
    hbm_apb_psel_0    = 'b0;
    hbm_apb_penable_0 = 'b0;
    hbm_apb_pwrite_0  = 'b0;
    hbm_apb_pwdata_0  = 'b0;
    hbm_apb_pstrb_0   = 'b0;
    hbm_apb_pready_0  = 'b0;
    hbm_apb_prdata_0  = 'b0;
    hbm_apb_pslverr_0 = 'b0;
  end

///////////////////////////////////////////////////////////////////////
///////////////// FLR resposne ////////////////////////////////////////
///////////////////////////////////////////////////////////////////////

  logic sh_cl_flr_assert_q = 'b0;

  // Auto FLR response
  always_ff @(posedge clk_main_a0)
    if (!rst_main_n) begin
      sh_cl_flr_assert_q <= 0;
      cl_sh_flr_done     <= 0;
    end else begin
      sh_cl_flr_assert_q <= sh_cl_flr_assert;
      cl_sh_flr_done     <= sh_cl_flr_assert_q && !cl_sh_flr_done;
    end

//=============================================================================
//
//=============================================================================

  always_comb begin
    PCIE_EP_TXP    = 'b0;
    PCIE_EP_TXN    = 'b0;

    PCIE_RP_PERSTN = 'b0;
    PCIE_RP_TXP    = 'b0;
    PCIE_RP_TXN    = 'b0;
  end
  //////////////////////////////////////////////////////////////////
  // clk & rst
  // clk_main_a0 = 250Mhz
  //   clk_main_a0 & rst_main_n -> clk_wiz_0_firesim(clk_in1, reset) ->
  //    clk_out1,locked -> clock

  //////////////////////////////////////////////////////////////////
  // OCL_CL         32bit <-> F1Shim ctrl    - need cross clock
  //  F1<->axi_clock_converter_ocl<->ocl
  // cl_sh_ddr_axi 512bit <-> F1Shim ddrport - need cross clock
  //  F1<->axi_clock_converter_dramslim<->axi_dwidth_converter_0<->ddr
endmodule // CL_TEMPLATE
