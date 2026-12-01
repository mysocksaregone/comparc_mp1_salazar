`timescale 10ns/10ns
`include "top.sv"

module top_tb;

    logic clk = 0;
    logic rst = 1;
    logic LED, RGB_R, RGB_G, RGB_B;


    top #(
        .IMEM_INIT_FILE_PREFIX("led_sequence")
        ) u0 (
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
        #5_000_000

        // print every register to compare with expected value
        $display("Final LED register = %h", u0.u_mem.leds);

        $finish;
    end

    // stop if the program never finishes
    initial begin
        #100_000_000
        $display("TIMEOUT");
        $finish;
    end

endmodule

