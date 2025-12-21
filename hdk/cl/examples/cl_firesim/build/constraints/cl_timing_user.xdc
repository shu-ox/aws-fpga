# =============================================================================
# Amazon FPGA Hardware Development Kit
#
# Copyright 2024 Amazon.com, Inc. or its affiliates. All Rights Reserved.
#
# Licensed under the Amazon Software License (the "License"). You may not use
# this file except in compliance with the License. A copy of the License is
# located at
#
#    http://aws.amazon.com/asl/
#
# or in the "license" file accompanying this file. This file is distributed on
# an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, express or
# implied. See the License for the specific language governing permissions and
# limitations under the License.
# =============================================================================


# Add timing constraints here
create_generated_clock -name BaseClock -source [get_pins -of [get_clocks host_clock]] [get_pins firesim_top/top/sim/target/OxRvxSimtHarness_/RationalClockBridge_clocks_0_buffer/O] -divide_by 1
set_multicycle_path 1 -setup -from [get_clocks BaseClock] -to [get_clocks BaseClock]
set_multicycle_path 0 -hold  -from [get_clocks BaseClock] -to [get_clocks BaseClock]

set_clock_groups -asynchronous \
  -group [get_clocks clk_out1_clk_wiz_0_firesim_1] \
  -group [get_clocks BaseClock]

set_clock_groups -asynchronous \
  -group [get_clocks clk_out1_clk_wiz_0_firesim_1] \
  -group [get_clocks clk]
