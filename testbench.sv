`timescale 1ns / 1ps

module testbench();
 
    logic clk_100MHz, reset, pedestrian_request;
     logic pedestrian_red, pedestrian_green, pedestrian_blue, car_red, car_green, car_blue;
     
     top top_dut(.*);
     
     initial #250 $stop();
     
     initial begin
        pedestrian_request=0;
        #160 pedestrian_request=1;
        #30 pedestrian_request=0;
     end
     
     initial begin
        clk_100MHz=0;
       forever #1 clk_100MHz=~clk_100MHz;
     end
     
     initial begin
     reset=1;
     #0.1 reset=0;
     end
endmodule
