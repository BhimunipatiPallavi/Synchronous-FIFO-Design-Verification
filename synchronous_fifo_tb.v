`timescale 1ns/1ps

module synchronous_fifo_tb;

    localparam DATA_WIDTH = 8;
    localparam DEPTH      = 8;
    localparam ADDR_WIDTH = 3;

    reg clk;
    reg rst_n;
    reg wr_en;
    reg rd_en;
    reg [DATA_WIDTH-1:0] din;

    wire [DATA_WIDTH-1:0] dout;
    wire full;
    wire empty;

    integer errors;

    synchronous_fifo #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH(DEPTH),
        .ADDR_WIDTH(ADDR_WIDTH)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .din(din),
        .dout(dout),
        .full(full),
        .empty(empty)
    );

    // Generate a 10 ns clock.
    always #5 clk = ~clk;

    task tick;
        begin
            @(posedge clk);
            #1;
        end
    endtask

    initial begin
        $dumpfile("fifo_waveform.vcd");
        $dumpvars(0, synchronous_fifo_tb);

        clk = 0;
        rst_n = 0;
        wr_en = 0;
        rd_en = 0;
        din = 0;
        errors = 0;

        // Apply reset.
        tick;
        rst_n = 1;
        tick;

        if (empty !== 1'b1) begin
            $display("ERROR: FIFO should be empty after reset");
            errors = errors + 1;
        end

        // Write three values into the FIFO.
        wr_en = 1;
        din = 8'd10; tick;
        din = 8'd20; tick;
        din = 8'd30; tick;
        wr_en = 0;

        if (empty !== 1'b0) begin
            $display("ERROR: FIFO should not be empty after writes");
            errors = errors + 1;
        end

        // Read values and check FIFO order.
        rd_en = 1;
        tick;
        if (dout !== 8'd10) begin
            $display("ERROR: Expected 10, received %0d", dout);
            errors = errors + 1;
        end

        tick;
        if (dout !== 8'd20) begin
            $display("ERROR: Expected 20, received %0d", dout);
            errors = errors + 1;
        end

        tick;
        if (dout !== 8'd30) begin
            $display("ERROR: Expected 30, received %0d", dout);
            errors = errors + 1;
        end
        rd_en = 0;
        tick;

        if (empty !== 1'b1) begin
            $display("ERROR: FIFO should be empty after all reads");
            errors = errors + 1;
        end

        // Fill all eight locations and check the FULL flag.
        wr_en = 1;
        din = 8'd1; tick;
        din = 8'd2; tick;
        din = 8'd3; tick;
        din = 8'd4; tick;
        din = 8'd5; tick;
        din = 8'd6; tick;
        din = 8'd7; tick;
        din = 8'd8; tick;
        wr_en = 0;

        if (full !== 1'b1) begin
            $display("ERROR: FIFO should be full");
            errors = errors + 1;
        end

        if (errors == 0)
            $display("TEST PASSED: all basic FIFO checks passed.");
        else
            $display("TEST FAILED: %0d error(s) detected.", errors);

        #10;
        $finish;
    end

endmodule
