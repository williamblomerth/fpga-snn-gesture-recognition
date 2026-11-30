`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: William Blomerth
// 
// Create Date: 11/24/2026 09:12:15 AM
// Design Name: 
// Module Name: memory_tb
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


module memory_tb(
    );
    
    reg clk, we; 
    reg [16:0] addr;
    wire [15:0] dout;
    
    bram_L1 #(
        .INIT_FILE("fc1_weight.mem")
        ) layer1bram(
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
    we = 0;
    addr = 0; #10;
    $display("Addr=0 Data=%h", dout); // Reads initial value 0x00

    addr = 13; #10;
    $display("Addr=1 Data=%h", dout); // Reads initial value 0x0D
    
    #100
    
    $writememh("fc1_output.mem", layer1bram.mem);
    $display("✅ BRAM contents dumped to fc1_output.mem");
    
    $finish;

    end
endmodule
