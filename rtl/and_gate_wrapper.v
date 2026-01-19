`timescale 1ns / 1ps

// Hardware wrapper for Basys3 FPGA
// Maps physical I/O to the and_gate module
// DO NOT MODIFY THIS FILE

module and_gate_wrapper(
    input  [1:0] sw,    // Switches: sw[0]=A, sw[1]=B
    output [2:0] led    // LEDs: led[0]=A, led[1]=B, led[2]=F
);

    wire F;

    // Instantiate the AND gate
    and_gate u_and_gate (
        .A(sw[0]),
        .B(sw[1]),
        .F(F)
    );

    // LED outputs for visual feedback
    assign led[0] = sw[0];  // Show input A
    assign led[1] = sw[1];  // Show input B
    assign led[2] = F;      // Show output F

endmodule
