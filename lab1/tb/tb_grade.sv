// Grading testbench for counter module
// This testbench outputs results in a format that can be automatically checked

module tb_grade;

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

    // Test cases
    initial begin
        $display("=== Counter Grading Tests ===");
        $display("");
        
        // Test 1: Reset behavior
        $display("Test 1: Reset");
        rst_n = 0;
        enable = 0;
        #20;
        if (count == 4'd0)
            $display("PASS: Counter is 0 after reset");
        else
            $display("FAIL: Counter is %d after reset (expected 0)", count);
        
        // Test 2: Count remains 0 when disabled
        $display("");
        $display("Test 2: Disabled counter");
        rst_n = 1;
        enable = 0;
        #50;
        if (count == 4'd0)
            $display("PASS: Counter stays at 0 when disabled");
        else
            $display("FAIL: Counter is %d when disabled (expected 0)", count);
        
        // Test 3: Count increments when enabled
        $display("");
        $display("Test 3: Counting up");
        enable = 1;
        #10; // Wait one clock cycle
        if (count == 4'd1)
            $display("PASS: Counter incremented to 1");
        else
            $display("FAIL: Counter is %d (expected 1)", count);
        
        #10; // Wait another cycle
        if (count == 4'd2)
            $display("PASS: Counter incremented to 2");
        else
            $display("FAIL: Counter is %d (expected 2)", count);
        
        // Test 4: Counter wraps around at 15
        $display("");
        $display("Test 4: Overflow behavior");
        // Skip to count = 14
        while (count != 4'd14) #10;
        $display("Counter at 14");
        #10;
        if (count == 4'd15)
            $display("PASS: Counter incremented to 15");
        else
            $display("FAIL: Counter is %d (expected 15)", count);
        
        #10;
        if (count == 4'd0)
            $display("PASS: Counter wrapped to 0");
        else
            $display("FAIL: Counter is %d after overflow (expected 0)", count);
        
        // Test 5: Disable after counting
        $display("");
        $display("Test 5: Disable mid-count");
        enable = 1;
        #30; // Count to 3
        enable = 0;
        @(posedge clk);
        @(posedge clk);
        if (count == 4'd3)
            $display("PASS: Counter stopped at 3 when disabled");
        else
            $display("FAIL: Counter is %d (expected 3)", count);
        
        // Test 6: Re-enable
        $display("");
        $display("Test 6: Re-enable counter");
        enable = 1;
        #10;
        if (count == 4'd4)
            $display("PASS: Counter resumed to 4");
        else
            $display("FAIL: Counter is %d (expected 4)", count);
        
        $display("");
        $display("=== All Tests Complete ===");
        $finish;
    end

endmodule
