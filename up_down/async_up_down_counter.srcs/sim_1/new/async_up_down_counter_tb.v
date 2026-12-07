`timescale 1ns / 1ps

module async_up_down_counter_tb;

    reg        clk, rst, up_down;
    wire [2:0] q;

    async_up_down_counter UUT (
        .clk(clk),
        .rst(rst),
        .up_down(up_down),
        .q(q)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("async_up_down_counter.vcd");
        $dumpvars(0, async_up_down_counter_tb);

        // Active-low reset asserted at start (rst = 0)
        up_down = 1'b1;
        rst     = 1'b0;
        #12;
        rst     = 1'b1;   // Release reset -> count UP (0 -> 1 -> ... -> 7 -> 0)

        #80;
        up_down = 1'b0;   // Switch to DOWN count around t = 92 ns

        #80;
        up_down = 1'b1;   // Switch back to UP count around t = 172 ns

        #78;
        rst     = 1'b0;   // Assert reset mid-count around t = 250 ns
        #15;
        rst     = 1'b1;   // Release reset around t = 265 ns

        #55;
        $finish;          // End around t = 320 ns
    end

    initial begin
        $monitor("time=%0t ns | rst=%b | up_down=%b | q=%b (%0d)",
                 $time, rst, up_down, q, q);
    end

endmodule