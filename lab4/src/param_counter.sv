module param_counter #(
    parameter N = 1
) (
    input logic clk, nRST, enable, load,
    input logic [N-1:0] load_value, terminal_value,
    output logic [N-1:0] count_value,
    output logic terminal_cnt
);

    logic [N-1:0] n_count_value;
    assign terminal_cnt = ((count_value == terminal_value) && nRST);

    always_comb begin
        n_count_value = count_value;
        if (load) n_count_value = load_value;
        else if (enable) n_count_value = (terminal_cnt) ? 0 : (count_value + 1'd1);
    end

    always_ff @(posedge clk, negedge nRST) begin
        if (!nRST) count_value <= '0;
        else count_value <= n_count_value;       
    end

endmodule
