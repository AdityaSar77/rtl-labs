`timescale 1ns / 1ns

module tb_fsm;

logic clk, nRST, in, valid;
string curr_test_name = "no test";

localparam PERIOD = 10ns;

always begin
    clk = 0;
    #(PERIOD / 2);
    clk = 1;
    #(PERIOD / 2);
end

fsm dut(
    .clk(clk),
    .nRST(nRST),
    .in_bit(in),
    .valid(valid)
);

task reset_dut;
begin
    nRST = 0;
    @(posedge clk);
    @(posedge clk);
    @(posedge clk);
    nRST = 1;
    @(posedge clk);
    @(posedge clk);
end
endtask

task automatic send_4bits(input logic [3:0] a);
    integer i;
    for (i = 3; i >= 0; i--) begin
        in = a[i];
        @(posedge clk);
    end
endtask


initial begin

    $dumpfile("waveform.vcd");
    $dumpvars(0, tb_fsm);

    reset_dut();
    @(posedge clk);

    // Send 1011 (valid = 1)
    send_4bits(4'b1011);
    @(posedge clk);

    // Send 1010 (valid stays 0)
    send_4bits(4'b1010);
    @(posedge clk);

    // Send 1011 1011 (no overlap, valid is 1 then 0)
    send_4bits(4'b1011);
    send_4bits(4'b1011);
    @(posedge clk);

    reset_dut();
    // Send 1011 0110
    send_4bits(4'b1011);
    send_4bits(4'b0110);
    @(posedge clk);

    $finish;
end



endmodule
