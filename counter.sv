`timescale 1ns / 1ps

module counter(
       input clock,rst,
       input counter_max,
       output logic [2:0] count
    );
    
   always_ff @(posedge clock,posedge rst) begin
      if(rst==1) begin
         count<=0;
      end
      else begin
         if(count==counter_max) begin
            count<=0;
         end
       else begin
          count<=count+1;
       end
      end
   end
endmodule
