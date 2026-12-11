`timescale 1ns / 1ps

module flipflop(
    input logic reset,
    input logic clock,
    input logic counter_rst,
    output logic data_out
);

always_ff @(posedge clock,posedge reset) begin
     if(reset==1) begin
         data_out<=0;
     end
     else begin
        data_out<=counter_rst;
     end
    end
endmodule
