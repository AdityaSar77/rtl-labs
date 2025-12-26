`timescale 1ns / 1ns

module tb_flex_shift_reg;

    logic clk, nRST, enable, load, serial_in, serial_out;
    localparam NUM_BITS = 4;
    logic [NUM_BITS-1:0] parallel_in, parallel_out;

    localparam PERIOD = 10ns;

    //Clock generation
    initial begin
        clk = 0;
        forever #(PERIOD/2) clk = ~clk;
    end


    flex_shift_reg #(
        .NUM_BITS(NUM_BITS)
    ) dut (
        .clk(clk),
        .nRST(nRST),
        .enable(enable),
        .load(load),
        .serial_in(serial_in),
        .parallel_in(parallel_in),
        .parallel_out(parallel_out),
        .serial_out(serial_out)
    );

    task reset_dut;
    begin
        nRST = 0;
        @(posedge clk);
        @(posedge clk);
        nRST = 1;
        @(posedge clk);
        @(posedge clk);
    end
    endtask

    task automatic send_4bits(input logic [3:0] a);
    //*SPECIFICALLY FOR SERIAL_IN
        integer i;
        for (i = 3; i >= 0; i--) begin
            serial_in = a[i];
            @(posedge clk);
        end
        repeat (4) @(posedge clk);
    endtask

    
    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_flex_shift_reg);
        reset_dut();
        @(posedge clk);
        enable = 0;
        load = 0;
        serial_in = '0;
        parallel_in = '0;

        //Serial In Serial Out Test- send in 1100 serially (1 -> 1 -> 0 -> 0)
        enable = 1;
        send_4bits(4'b1100);
        @(posedge clk);

        enable = 0;
        @(posedge clk);
        //Serial In Parallel Out Test- send in 1100 serially, keep enable high for 4 cycles, then check parallel_out
        enable = 1;
        send_4bits(4'b1100);
        enable = 0;

        @(posedge clk);
        //Parallel In Parallel Out Test- Set parallel in to 0101, and load = 1
        load = 1;
        parallel_in = 4'b0101;
        @(posedge clk);

        load = 0;
        @(posedge clk);

        //Priority Test- Load or enable?
        load = 1;
        enable = 1;
        parallel_in = 4'b1001;
        send_4bits(4'b0110);
        load = 0;
        enable = 0;

        @(posedge clk);
        
        reset_dut();

        //Hold Test
        load = 0;
        enable = 0;
        parallel_in = 4'b1001;
        send_4bits(4'b0110);

        @(posedge clk);
        $finish;
    end

endmodule
