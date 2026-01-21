`timescale 1ns / 1ps

module and_gate(
    input  A,   // First input
    input  B,   // Second input
    output F    // Output: F = A & B
);

    // TODO: Implement 2-input AND gate
    // F should be HIGH when BOTH A AND B are HIGH
    assign F = A&B;  // <-- Replace this line with correct logic

endmodule
