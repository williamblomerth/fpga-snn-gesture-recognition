`timescale 1ns / 1ps
// BRAM_SINGLE_MACRO: Single Port RAM
//                    7 Series
// Xilinx HDL Language Template, version 2026.2
/////////////////////////////////////////////////////////////////////
//  READ_WIDTH | BRAM_SIZE | READ Depth  | ADDR Width |            //
// WRITE_WIDTH |           | WRITE Depth |            |  WE Width  //
// ============|===========|=============|============|============//
//    37-72    |  "36Kb"   |      512    |    9-bit   |    8-bit   //
//    19-36    |  "36Kb"   |     1024    |   10-bit   |    4-bit   //
//    19-36    |  "18Kb"   |      512    |    9-bit   |    4-bit   //
//    10-18    |  "36Kb"   |     2048    |   11-bit   |    2-bit   //
//    10-18    |  "18Kb"   |     1024    |   10-bit   |    2-bit   //
//     5-9     |  "36Kb"   |     4096    |   12-bit   |    1-bit   //
//     5-9     |  "18Kb"   |     2048    |   11-bit   |    1-bit   //
//     3-4     |  "36Kb"   |     8192    |   13-bit   |    1-bit   //
//     3-4     |  "18Kb"   |     4096    |   12-bit   |    1-bit   //
//       2     |  "36Kb"   |    16384    |   14-bit   |    1-bit   //
//       2     |  "18Kb"   |     8192    |   13-bit   |    1-bit   //
//       1     |  "36Kb"   |    32768    |   15-bit   |    1-bit   //
//       1     |  "18Kb"   |    16384    |   14-bit   |    1-bit   //
/////////////////////////////////////////////////////////////////////

module bram #(
    parameter       INIT_FILE = "NONE",
    parameter       WIDTH = 16,
    parameter       DEPTH = 384
) (
    input wire      clk,
    input [WIDTH-1:0] wdata,
    input wire      we,
    input wire [$clog2(DEPTH)-1:0] addr,
    output wire [WIDTH-1:0] rdata
    );
    
    BRAM_SINGLE_MACRO #(
      .BRAM_SIZE("18Kb"), // Target BRAM, "18Kb" or "36Kb"
      .DEVICE("7SERIES"), // Target Device: "7SERIES"
      .DO_REG(0), // Optional output register (0 or 1)
      // .INIT(36'h000000000), // Initial values on output port
      .INIT_FILE (INIT_FILE),
      .WRITE_WIDTH(WIDTH), // Valid values are 1-72 (37-72 only valid when BRAM_SIZE="36Kb")
      .READ_WIDTH(WIDTH),  // Valid values are 1-72 (37-72 only valid when BRAM_SIZE="36Kb")
      .SRVAL(36'h000000000), // Set/Reset value for port output
      .WRITE_MODE("READ_FIRST") // "WRITE_FIRST", "READ_FIRST", or "NO_CHANGE"
    ) BRAM_SINGLE_MACRO_inst (
      .DO(rdata),       // Output data, width defined by READ_WIDTH parameter
      .ADDR({1'b0, addr}),   // Input address, width defined by read/write port depth
      .CLK(clk),     // 1-bit input clock
      .DI(wdata),       // Input data port, width defined by WRITE_WIDTH parameter
      .EN(1'b1),       // 1-bit input RAM enable
      .REGCE(1'b0), // 1-bit input output register enable
      .RST(1'b0),     // 1-bit input reset
      .WE({2{we}})        // Input write enable, width defined by write port depth      
    );
    // End of BRAM_SINGLE_MACRO_inst instantiation
endmodule
