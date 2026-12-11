`timescale 1ns / 1ps

module or_gate(
      input logic in,reset,
      output logic out
    );
    assign out=in|reset;
endmodule
