`timescale 10ns/10ns
`include "top.sv"

module top_tb;

    logic clk = 0;
    logic rst = 1;
    logic LED, RGB_R, RGB_G, RGB_B;


    top u0 (
        .clk            (clk),
        .rst            (rst),
        .LED            (LED),
        .RGB_R          (RGB_R),
        .RGB_G          (RGB_G),
        .RGB_B          (RGB_B)
    );

    always begin
        #4
        clk = ~clk;
    end

    always @(posedge clk)
        $display ("%8t pc=%h state=%d ir=%h", $time, u0.pc,
        u0.u_control_unit.state, u0.ir);

    initial begin
        $dumpfile("top.vcd");
        $dumpvars(0, top_tb);

        // hold reset for 4 clock cycles
        repeat (4) @(posedge clk);
        rst <= 0;

        // wait until the processor is done
        wait (u0.pc == 32'h0000108c);

        // print every register to compare with expected value
        for (int i = 0; i < 32; i++)
            $display("x%d = %h", i, u0.u_reg.registers[i]);

        $finish;
    end

    // stop if the program never finishes
    initial begin
        #100000
        $display("TIMEOUT");
        $finish;
    end

endmodule

