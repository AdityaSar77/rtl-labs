// Grading testbench for FSM module (sequence detector for 1011)
// Tests overlapping pattern detection with reset scenarios

module tb_grade;

    // Testbench signals
    logic clk;
    logic rst_n;
    logic in_bit;
    logic match;

    // Instantiate FSM
    fsm dut (
        .clk(clk),
        .nRST(rst_n),
        .in_bit(in_bit),
        .valid(match)
    );

    // Clock generation (10ns period = 100MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Task: Apply input bit and wait for next clock edge
    task automatic apply_bit(input logic b);
        in_bit = b;
        @(posedge clk);
        #1;  // Small delay after clock edge for signal stability
    endtask

    // Task: Check if match signal matches expected value
    task automatic check_match(input logic expected, input string test_desc);
        if (match === expected)
            $display("PASS: %s (match=%b)", test_desc, match);
        else
            $display("FAIL: %s (match=%b, expected=%b)", test_desc, match, expected);
    endtask

    // Main test sequence
    initial begin
        $display("=== FSM Pattern Detector Tests ===");
        $display("Pattern: 1011 (overlapping allowed)");
        $display("");

        // Initialize
        in_bit = 0;
        rst_n = 0;

        // Test reset behavior
        $display("Test 1: Reset behavior");
        repeat (2) @(posedge clk);
        #1;
        check_match(1'b0, "Output during reset");

        // Release reset
        rst_n = 1;
        @(posedge clk);
        #1;

        // Test 2: No-match stream (all zeros)
        $display("");
        $display("Test 2: All zeros (no match)");
        apply_bit(0); check_match(1'b0, "After 0");
        apply_bit(0); check_match(1'b0, "After 00");
        apply_bit(0); check_match(1'b0, "After 000");
        apply_bit(0); check_match(1'b0, "After 0000");

        // Test 3: Single pattern match (1011)
        $display("");
        $display("Test 3: Single pattern 1011");
        apply_bit(1); check_match(1'b0, "After 1");
        apply_bit(0); check_match(1'b0, "After 10");
        apply_bit(1); check_match(1'b0, "After 101");
        apply_bit(1); check_match(1'b1, "After 1011 - MATCH!");

        // Test 4: False start (101 followed by 0)
        $display("");
        $display("Test 4: False start 1010");
        apply_bit(0); check_match(1'b0, "After 1010 (no match)");

        // Test 5: Overlapping patterns (10110 11)
        $display("");
        $display("Test 5: Overlapping patterns");
        apply_bit(1); check_match(1'b0, "After 1");
        apply_bit(0); check_match(1'b0, "After 10");
        apply_bit(1); check_match(1'b0, "After 101");
        apply_bit(1); check_match(1'b1, "After 1011 - MATCH 1!");
        apply_bit(0); check_match(1'b0, "After 10110");
        apply_bit(1); check_match(1'b0, "After 101101");
        apply_bit(1); check_match(1'b1, "After 1011011 - MATCH 2!");

        // Test 6: Back-to-back patterns
        $display("");
        $display("Test 6: Back-to-back patterns 10111011");
        apply_bit(1); check_match(1'b1, "After 1 (from previous 1011)");
        apply_bit(0); check_match(1'b0, "After 10");
        apply_bit(1); check_match(1'b0, "After 101");
        apply_bit(1); check_match(1'b1, "After 1011 - MATCH!");

        // Test 7: Reset clears state
        $display("");
        $display("Test 7: Reset clears detection");
        apply_bit(1); check_match(1'b1, "Before reset (from 1011)");
        
        rst_n = 0;
        @(posedge clk);
        #1;
        check_match(1'b0, "During reset");
        
        rst_n = 1;
        @(posedge clk);
        #1;
        
        // Verify state is cleared - send partial pattern
        apply_bit(1); check_match(1'b0, "After reset: 1");
        apply_bit(0); check_match(1'b0, "After reset: 10");
        apply_bit(1); check_match(1'b0, "After reset: 101");
        apply_bit(1); check_match(1'b1, "After reset: 1011 - MATCH!");

        // Test 8: Edge case - all ones
        $display("");
        $display("Test 8: All ones (no match)");
        apply_bit(1); check_match(1'b1, "After 1 (from previous 1011)");
        apply_bit(1); check_match(1'b0, "After 11");
        apply_bit(1); check_match(1'b0, "After 111");
        apply_bit(1); check_match(1'b0, "After 1111");

        $display("");
        $display("=== All Tests Complete ===");
        $finish;
    end

endmodule
