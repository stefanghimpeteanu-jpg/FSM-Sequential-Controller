`timescale 1ns / 1ps

module top(
    input logic clk_100MHz, reset, pedestrian_request,
    output logic pedestrian_red,
    output logic pedestrian_green,
    output logic pedestrian_blue,
    output logic car_red,
    output logic car_green,   
    output logic car_blue
    );
    
    
    logic w0,w2,w3,w4,w5;
    logic [2:0] w1;
    
    freq_div f( 
       .clk_100MHz(clk_100MHz),
       .reset(reset),
       .clk_1Hz(w0)
    );
    
    fsm f1(
       .reset(reset),
       .clock(w0),
       .pedestrian_request(pedestrian_request),
       .count(w1),
       .counter_rst(w2),
       .counter_max(w3),
       .pedestrian_red(pedestrian_red),
       .pedestrian_green(pedestrian_green),
       .pedestrian_blue(pedestrian_blue),
       .car_red(car_red),
       .car_green(car_green),   
       .car_blue(car_blue)
    );
    
    flipflop ff(
        .clock(w0),
        .reset(reset),
        .counter_rst(w1),
        .data_out(w4)
    );
    
    or_gate o(
        .in(w4),
        .reset(reset),
        .out(w5)
    );
    
    counter c(
        .clock(w0),
        .rst(w5),
        .counter_max(w3),
        .count(w1)
    );
endmodule
