    module tb_grade;

        localparam int NUM_BITS = 8;

        logic                   clk;
        logic                   nRST;
        logic                   enable;
        logic                   load;
        logic [NUM_BITS-1:0]     load_value;
        logic [NUM_BITS-1:0]     terminal_value;
        logic [NUM_BITS-1:0]     count_value;
        logic                   terminal_cnt;

        param_counter #(
            .N(NUM_BITS)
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

        initial begin
            clk = 1'b0;
            forever #5 clk = ~clk;
        end

        task automatic apply_cycle(
            input logic en,
            input logic ld,
            input logic [NUM_BITS-1:0] lv,
            input logic [NUM_BITS-1:0] tv
        );
            enable         = en;
            load           = ld;
            load_value     = lv;
            terminal_value = tv;
            @(posedge clk);
            #1;
        endtask

        task automatic check_count(input logic [NUM_BITS-1:0] expected, input string test_desc);
            if (count_value === expected)
                $display("PASS: %s (count_value=%0d / 0x%0h)", test_desc, count_value, count_value);
            else
                $display("FAIL: %s (count_value=%0d / 0x%0h, expected=%0d / 0x%0h)", test_desc, count_value, count_value, expected, expected);
        endtask

        task automatic check_term(input logic expected, input string test_desc);
            if (terminal_cnt === expected)
                $display("PASS: %s (terminal_cnt=%b)", test_desc, terminal_cnt);
            else
                $display("FAIL: %s (terminal_cnt=%b, expected=%b)", test_desc, terminal_cnt, expected);
        endtask

        task automatic check_xfree(input string test_desc);
            if ((^count_value === 1'bX) || (terminal_cnt === 1'bX))
                $display("FAIL: %s (X/Z detected: count_value=%b terminal_cnt=%b)", test_desc, count_value, terminal_cnt);
            else
                $display("PASS: %s (X-free: count_value=%b terminal_cnt=%b)", test_desc, count_value, terminal_cnt);
        endtask

        initial begin
            logic [NUM_BITS-1:0] exp;
            logic [NUM_BITS-1:0] tv;

            $display("=== Parameterized Counter Tests ===");
            $display("NUM_BITS=%0d", NUM_BITS);
            $display("");

            enable         = 1'b0;
            load           = 1'b0;
            load_value     = '0;
            terminal_value = '0;
            nRST           = 1'b0;

            exp = '0;
            tv  = 8'd10;

            $display("Test 1: Reset behavior");
            repeat (2) @(posedge clk);
            #1;
            check_count('0, "During reset count is 0");
            check_xfree("During reset");
            check_term((('0) == tv), "During reset terminal_cnt reflects count==terminal");

            nRST = 1'b1;
            @(posedge clk);
            #1;

            $display("");
            $display("Test 2: Hold when enable=0, load=0");
            terminal_value = tv;
            apply_cycle(1'b0, 1'b0, '0, tv);
            check_count(exp, "Hold retains value");
            check_term((exp == tv), "terminal_cnt correct while holding");

            $display("");
            $display("Test 3: Load sets counter (load has priority over enable)");
            apply_cycle(1'b1, 1'b1, 8'd5, tv);
            exp = 8'd5;
            check_count(exp, "Load to 5 with enable=1");
            check_term((exp == tv), "terminal_cnt after load");

            apply_cycle(1'b0, 1'b1, 8'd7, tv);
            exp = 8'd7;
            check_count(exp, "Load to 7 with enable=0");
            check_term((exp == tv), "terminal_cnt after load (enable=0)");

            $display("");
            $display("Test 4: Count up when enabled");
            apply_cycle(1'b1, 1'b0, '0, tv); exp = exp + 1; check_count(exp, "Increment once");
            apply_cycle(1'b1, 1'b0, '0, tv); exp = exp + 1; check_count(exp, "Increment twice");
            apply_cycle(1'b1, 1'b0, '0, tv); exp = exp + 1; check_count(exp, "Increment three times");
            check_term((exp == tv), "terminal_cnt during counting");

            $display("");
            $display("Test 5: Terminal count assertion at terminal value");
            apply_cycle(1'b1, 1'b1, 8'd8, tv);
            exp = 8'd8;
            check_count(exp, "Load to 8");
            check_term(1'b0, "At 8, terminal_cnt low");

            apply_cycle(1'b1, 1'b0, '0, tv);
            exp = 8'd9;
            check_count(exp, "Increment to 9");
            check_term(1'b0, "At 9, terminal_cnt low");

            apply_cycle(1'b1, 1'b0, '0, tv);
            exp = 8'd10;
            check_count(exp, "Increment to 10");
            check_term(1'b1, "At 10, terminal_cnt high");

            $display("");
            $display("Test 6: Rollover to 0 on next enabled cycle after terminal");
            apply_cycle(1'b1, 1'b0, '0, tv);
            exp = '0;
            check_count(exp, "After terminal, rollover to 0");
            check_term(1'b0, "After rollover, terminal_cnt low");

            $display("");
            $display("Test 7: Hold at terminal when enable=0 (no rollover without enable)");
            apply_cycle(1'b1, 1'b1, tv, tv);
            exp = tv;
            check_count(exp, "Load exactly terminal value");
            check_term(1'b1, "terminal_cnt high at terminal");

            apply_cycle(1'b0, 1'b0, '0, tv);
            check_count(exp, "Hold keeps terminal value when enable=0");
            check_term(1'b1, "terminal_cnt remains high while holding at terminal");

            $display("");
            $display("Test 8: Reset mid-stream clears count");
            apply_cycle(1'b1, 1'b0, '0, tv);
            nRST = 1'b0;
            @(posedge clk);
            #1;
            exp = '0;
            check_count(exp, "Reset clears count to 0");
            check_xfree("After reset asserted");

            nRST = 1'b1;
            @(posedge clk);
            #1;
            check_xfree("After reset deasserted");

            $display("");
            $display("=== All Tests Complete ===");
            $finish;
        end

    endmodule
