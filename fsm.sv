`timescale 1ns / 1ps

module fsm(
    input logic clock,
    input logic pedestrian_request,
    input logic reset,
    input logic [2:0] count,
    output logic counter_rst,
    output logic counter_max,
    output logic pedestrian_red,
    output logic pedestrian_green,
    output logic pedestrian_blue,
    output logic car_red,
    output logic car_green,   
    output logic car_blue
);

localparam Q0 = 0;
localparam Q1 = 1;
localparam Q2 = 2;
localparam Q3 = 3;

logic [2:0] state, state_next;

always_ff @(posedge clock, posedge reset) begin
    if(reset == 1)
        state <= Q0;
    else
        state <= state_next;
end

always_comb begin
    state_next = state;
    case(state)
        Q0: begin
                if(count==counter_max) state_next = Q1;
            end
        Q1: begin
                if( reset==1) state_next = Q2;
                if(count==counter_max) state_next = Q3;
            end
        Q2: begin
                if(count==counter_max) state_next = Q3;
                if(reset==0) state_next = Q1;
            end
        Q3: begin
                if(count==counter_max) state_next = Q0;
            end
        default: state_next = Q0;
	endcase
end

assign counter_rst=(state!=state_next);

    always_comb begin
       if(state==Q0) begin
           car_red=1;
           car_green=0;
           car_blue=0;
           pedestrian_green=1;
           pedestrian_red=0;
           pedestrian_blue=0;
           counter_max=7;
       end
       if(state==Q1) begin
           car_red=0;
           car_green=1;
           car_blue=0;
           pedestrian_green=0;
           pedestrian_red=1;
           pedestrian_blue=0;
           counter_max=7;
       end
       if(state==Q2) begin
           car_red=0;
           car_green=1;
           car_blue=0;
           pedestrian_green=0;
           pedestrian_red=1;
           pedestrian_blue=0;
           counter_max=3;
       end
       if(state==Q3) begin
           car_red=1;
           car_green=1;
           car_blue=0;
            pedestrian_green=0;
           pedestrian_red=1;
            pedestrian_blue=0;
           counter_max=3;
       end
    end

endmodule