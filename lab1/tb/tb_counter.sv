// Testbench for counter module
// This demonstrates how to write a testbench with waveform generation

module tb_counter;

    // Testbench signals
    logic       clk;
    logic       rst_n;
    logic       enable;
    logic [3:0] count;

    // Instantiate the counter
    counter #(
        .WIDTH(4)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .enable(enable),
        .count(count)
    );

    // Clock generation (10ns period = 100MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test stimulus
    initial begin
        // Initialize waveform dump
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_counter);

        // Initialize signals
        rst_n = 0;
        enable = 0;

        // Reset sequence
        #20 rst_n = 1;
        $display("Reset released at time %0t", $time);

        // Enable counter
        #10 enable = 1;
        $display("Counter enabled at time %0t", $time);

        // Run for some cycles
        #200;

        // Disable counter
        enable = 0;
        $display("Counter disabled at time %0t", $time);

        // Run a bit more
        #50;

        // Re-enable counter
        enable = 1;
        $display("Counter re-enabled at time %0t", $time);

        #100;

        // Finish simulation
        $display("Simulation complete at time %0t", $time);
        $display("Final count value: %d", count);
        $finish;
    end

    // Monitor count changes
    always @(posedge clk) begin
        if (rst_n && enable) begin
            $display("Time=%0t count=%d", $time, count);
        end
    end

endmodule
