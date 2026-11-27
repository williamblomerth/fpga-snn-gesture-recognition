`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: William Blomerth
// 
// Create Date: 11/26/2026 09:58:25 AM
// Design Name: 
// Module Name: bram_macro_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: Use .mem init files to test exported weight compatibility with BRAM.
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module bram_macro_tb(
);
    reg clk, we;
    reg [8:0] addr;
    wire [15:0] dout;
    
    bram #(
        .DEPTH      (384),
        .WIDTH      (16),
        .INIT_FILE  ("fc2_weight.mem")
        ) layer2bram(
            .clk(clk),
            .we(we),
            .addr(addr),
            .rdata(dout)
            );
    
    initial begin
        clk = 1'b0;
    end
    always #5 clk = ~clk;
    
    
    initial begin
    #110
    we = 0;
    addr = 0; #10;
    $display("Addr=0 Data=%h", dout); // Reads initial value 0x00

    addr = 13; #10;
    $display("Addr=1 Data=%h", dout); // Reads initial value 0x0D
    
    #100
    
    // $writememh("fc2_output.mem", layer2bram.mem);
    // $display("✅ BRAM contents dumped to fc2_output.mem");
    
    $finish;

    end
endmodule
