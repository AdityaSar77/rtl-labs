`timescale 1ns / 1ns

module flex_shift_reg #(parameter NUM_BITS = 1) (
    input logic clk, nRST, enable, load, serial_in,
    input logic [NUM_BITS-1:0] parallel_in,
    output logic [NUM_BITS-1:0] parallel_out,
    output logic serial_out
);

    logic [NUM_BITS-1:0] n_parallel_out;
    
    always_comb begin
        n_parallel_out = parallel_out;
        serial_out = parallel_out[0];

        if (load) n_parallel_out = parallel_in;
        else if (enable) n_parallel_out = {serial_in, parallel_out[NUM_BITS-1:1]};
    end

    always_ff @(posedge clk, negedge nRST) begin
        if (!nRST) parallel_out <= '0;
        else parallel_out <= n_parallel_out;
    end

endmodule
