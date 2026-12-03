`timescale 10ns/10ns
`include "top.sv"

module top_tb;

    logic clk = 0;
    logic rst = 1;
    logic LED, RGB_R, RGB_G, RGB_B;


    top #(
        .IMEM_INIT_FILE_PREFIX("rv32i_test")
        ) u0 (
        .clk            (clk),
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

        // wait until the processor is done
        wait (u0.pc == 32'h0000108c);
        @(posedge clk);

        for (int i = 0; i < 32; i++)
            $display("x%0d = %h", i, u0.u_reg.registers[i]);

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

