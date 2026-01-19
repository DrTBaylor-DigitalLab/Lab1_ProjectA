`timescale 1ns / 1ps

module and_gate_tb;

    reg  A, B;
    wire F;

    integer errors;

    // Instantiate the Unit Under Test (UUT)
    and_gate uut (
        .A(A),
        .B(B),
        .F(F)
    );

    initial begin
        errors = 0;

        $display("===========================================");
        $display("   AND Gate Testbench - Starting Tests");
        $display("===========================================");
        $display("   Testing: F = A & B");
        $display("===========================================");

        // Test case 1: A=0, B=0, expect F=0
        A = 1'b0; B = 1'b0;
        #10;
        if (F !== 1'b0) begin
            $display("FAIL: A=%b, B=%b, F=%b (expected 0)", A, B, F);
            errors = errors + 1;
        end else begin
            $display("PASS: A=%b, B=%b, F=%b", A, B, F);
        end

        // Test case 2: A=0, B=1, expect F=0
        A = 1'b0; B = 1'b1;
        #10;
        if (F !== 1'b0) begin
            $display("FAIL: A=%b, B=%b, F=%b (expected 0)", A, B, F);
            errors = errors + 1;
        end else begin
            $display("PASS: A=%b, B=%b, F=%b", A, B, F);
        end

        // Test case 3: A=1, B=0, expect F=0
        A = 1'b1; B = 1'b0;
        #10;
        if (F !== 1'b0) begin
            $display("FAIL: A=%b, B=%b, F=%b (expected 0)", A, B, F);
            errors = errors + 1;
        end else begin
            $display("PASS: A=%b, B=%b, F=%b", A, B, F);
        end

        // Test case 4: A=1, B=1, expect F=1
        A = 1'b1; B = 1'b1;
        #10;
        if (F !== 1'b1) begin
            $display("FAIL: A=%b, B=%b, F=%b (expected 1)", A, B, F);
            errors = errors + 1;
        end else begin
            $display("PASS: A=%b, B=%b, F=%b", A, B, F);
        end

        $display("===========================================");
        if (errors == 0) begin
            $display("   ALL TESTS PASSED!");
            $display("===========================================");
            $finish;
        end else begin
            $display("   TESTS FAILED: %0d errors", errors);
            $display("===========================================");
            $fatal(1, "Testbench failed");
        end
    end

endmodule
