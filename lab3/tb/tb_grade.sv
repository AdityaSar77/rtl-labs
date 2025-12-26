// Grading testbench for Flexible Shift Register module
// Tests reset, hold, load, shift, and control-priority behavior

module tb_grade;

    // Testbench parameters
    localparam int NUM_BITS = 8;

    // Testbench signals
    logic clk;
    logic nRST;
    logic shift_enable;
    logic load_enable;
    logic serial_in;
    logic [NUM_BITS-1:0] parallel_in;
    logic [NUM_BITS-1:0] parallel_out;

    // Instantiate DUT
    flex_shift_reg #(
        .NUM_BITS(NUM_BITS)
    ) dut (
        .clk(clk),
        .nRST(nRST),
        .enable(shift_enable),
        .load(load_enable),
        .serial_in(serial_in),
        .parallel_in(parallel_in),
        .parallel_out(parallel_out)
    );

    // Clock generation (10ns period = 100MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Task: Apply inputs and wait for next clock edge
    task automatic apply_cycle(
        input logic ld_en,
        input logic sh_en,
        input logic s_in,
        input logic [NUM_BITS-1:0] p_in
    );
        load_enable  = ld_en;
        shift_enable = sh_en;
        serial_in    = s_in;
        parallel_in  = p_in;
        @(posedge clk);
        #1;  // Small delay after clock edge for signal stability
    endtask

    // Task: Check if parallel_out matches expected value
    task automatic check_out(input logic [NUM_BITS-1:0] expected, input string test_desc);
        if (parallel_out === expected)
            $display("PASS: %s (parallel_out=%b)", test_desc, parallel_out);
        else
            $display("FAIL: %s (parallel_out=%b, expected=%b)", test_desc, parallel_out, expected);
    endtask

    // Task: Check that parallel_out contains no X/Z
    task automatic check_xfree(input string test_desc);
        if (^parallel_out === 1'bX)
            $display("FAIL: %s (parallel_out contains X/Z: %b)", test_desc, parallel_out);
        else
            $display("PASS: %s (parallel_out X-free: %b)", test_desc, parallel_out);
    endtask

    // Main test sequence
    initial begin
        logic [NUM_BITS-1:0] exp;

        $display("=== Flexible Shift Register Tests ===");
        $display("NUM_BITS=%0d", NUM_BITS);
        $display("");

        // Initialize
        shift_enable = 0;
        load_enable  = 0;
        serial_in    = 1;
        parallel_in  = '0;
        nRST        = 0;
        exp          = '0;

        // Test 1: Reset behavior
        $display("Test 1: Reset behavior");
        repeat (2) @(posedge clk);
        #1;
        check_out('0, "Output during reset");
        check_xfree("After reset");

        // Release reset
        nRST = 1;
        @(posedge clk);
        #1;

        // Test 2: Hold behavior
        $display("");
        $display("Test 2: Hold behavior");
        apply_cycle(0, 0, 0, '0); check_out(exp, "Hold with no enables (still 0)");

        // Test 3: Parallel load
        $display("");
        $display("Test 3: Parallel load");
        apply_cycle(1, 0, 0, 8'hA5); exp = 8'hA5; check_out(exp, "Load 0xA5");
        apply_cycle(0, 0, 0, '0);                 check_out(exp, "Hold retains 0xA5");

        // Test 4: Shifting in bits (assumes RIGHT shift: new bit enters MSB)
        $display("");
        $display("Test 4: Shift operation (RIGHT shift assumed, serial_in enters MSB)");
        apply_cycle(0, 1, 1, '0); exp = {1'b1, exp[NUM_BITS-1:1]}; check_out(exp, "Shift in 1");
        apply_cycle(0, 1, 0, '0); exp = {1'b0, exp[NUM_BITS-1:1]}; check_out(exp, "Shift in 0");
        apply_cycle(0, 1, 1, '0); exp = {1'b1, exp[NUM_BITS-1:1]}; check_out(exp, "Shift in 1");

        // Test 5: Load overrides shift (priority)
        $display("");
        $display("Test 5: Control priority (load overrides shift)");
        apply_cycle(1, 1, 0, 8'h3C); exp = 8'h3C; check_out(exp, "Load+Shift asserted: expect load 0x3C");

        // Test 6: Multiple consecutive shifts
        $display("");
        $display("Test 6: Multiple consecutive shifts");
        apply_cycle(0, 1, 1, '0); exp = {1'b1, exp[NUM_BITS-1:1]};
        apply_cycle(0, 1, 1, '0); exp = {1'b1, exp[NUM_BITS-1:1]};
        apply_cycle(0, 1, 0, '0); exp = {1'b0, exp[NUM_BITS-1:1]};
        apply_cycle(0, 1, 0, '0); exp = {1'b0, exp[NUM_BITS-1:1]};
        check_out(exp, "After 4 more shifts (1,1,0,0)");

        // Test 7: Reset clears state mid-stream
        $display("");
        $display("Test 7: Reset clears register mid-stream");
        apply_cycle(0, 1, 1, '0); exp = {1'b1, exp[NUM_BITS-1:1]}; check_out(exp, "Shift once before reset");

        nRST = 0;
        @(posedge clk);
        #1;
        exp = '0;
        check_out(exp, "During reset clears register");

        nRST = 1;
        @(posedge clk);
        #1;

        // Test 8: Post-reset behavior (load then shift)
        $display("");
        $display("Test 8: Post-reset load then shift");
        apply_cycle(1, 0, 0, 8'hF0); exp = 8'hF0; check_out(exp, "Load 0xF0 after reset");
        apply_cycle(0, 1, 1, '0);    exp = {1'b1, exp[NUM_BITS-1:1]}; check_out(exp, "Shift in 1 after load");

        $display("");
        $display("=== All Tests Complete ===");
        $finish;
    end

endmodule
