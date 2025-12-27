`timescale 1ns/1ns

module tb_param_counter;

    logic clk, nRST, enable, load, terminal_cnt;
    localparam N = 4;
    logic [N-1:0] load_value, terminal_value, count_value;

    localparam PERIOD = 10ns;

    //Clock generation
    initial begin
        clk = 0;
        forever #(PERIOD/2) clk = ~clk;
    end

    param_counter #(
        .N(N)
    ) dut (
        .clk(clk),
        .nRST(nRST),
        .enable(enable),
        .load(load),
        .load_value(load_value),
        .terminal_value(terminal_value),
        .count_value(count_value),
        .terminal_cnt(terminal_cnt)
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

    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_flex_shift_reg);
        reset_dut();
        enable = 0;
        load = 0;
        load_value = '0;
        terminal_value = '0;

        //Test 1: Testing basic functionality
        terminal_value = 4'd10;
        enable = 1'b1;

        repeat (13) @(posedge clk);
        enable = 1'b0;

        //Test 2: Load 3'd5 and count to 10
        @(posedge clk);
        load_value = 3'd5;
        load = 1'b1;
        @(posedge clk);
        load = 1'b0;
        repeat (15) @(posedge clk);
        
        //Test 3: Count to 3'd3, then load 3'd5 and count to 10
        enable = 1'b1;
        repeat (3) @(posedge clk);
        enable = 1'b0;
        load = 1'b1;
        load_value = 3'd5;
        @(posedge clk);
        load = 1'b0;
        repeat (15) @(posedge clk);

        //Test 4: Count to 3'd6, then load 3'd5 
        reset_dut();
        enable = 1'b1;
        repeat (6) @(posedge clk);
        enable = 1'b0;
        load = 1'b1;
        load_value = 3'd5;
        @(posedge clk);
        load = 1'b0;
        repeat (15) @(posedge clk);

        //Test 5: Priority test. Count to 6, then load 5, and count to 10
        reset_dut();
        enable = 1'b1;
        repeat(6) @(posedge clk);
        load = 1'b1;
        load_value = 3'd5;
        @(posedge clk);
        load = 1'b0;
        repeat (15) @(posedge clk);


        $finish;
    end

endmodule
