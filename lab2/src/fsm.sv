`timescale 1ns / 1ns

module fsm (
    input logic clk, nRST, in_bit,
    output logic valid
);

    typedef enum logic [2:0]{ 
        IDLE,
        R0, R1, R2, R3
    } state_t;
    state_t state, n_state;
    

    always_ff @(posedge clk, negedge nRST) begin
        if (!nRST) begin
            state <= IDLE;
        end else begin
            state <= n_state;
        end
    end

    always_comb begin
        valid = '0;
        n_state = state;
        case (state)
            IDLE: begin
                if (in_bit) n_state = R0;
                else n_state = IDLE;
            end

            R0: begin
                if (!in_bit) n_state = R1;
                else n_state = R0;
            end

            R1: begin
                if (in_bit) n_state = R2;
                else n_state = IDLE;
            end

            R2: begin
                if (in_bit) n_state = R3;
                else n_state = R1;
            end

            R3: begin
                valid = 1'b1;
                if (in_bit) n_state = R0;
                else n_state = R1 ;
            end
        endcase
    end

endmodule
