module D_FF (
  q,d,clk,reset
);
output q;
input d,clk,reset;
reg q;

    always @(posedge reset or negedge clk) begin
        if (reset) begin 
        q = 1'b0;
        end
        else begin
        q =d;
        end
    end 

endmodule;

module T_FF (
    q,clk,reset
);
input clk, reset;
output q;
wire d;
D_FF dff0 (q, d, clk, reset);
not n1(d, q);
    
endmodule

module ripple_carry_counter (
    q, clk, reset
);
input clk, reset;
output [3:0] q;

T_FF tffO(q[0],clk, reset);
T_FF tffl(q[1],q[0], reset);
T_FF tff2(q[2],q[1], reset);
T_FF tff3(q[3],q[2], reset);
endmodule;


module stimulus;
reg clk;
reg reset;
wire[3:0] q;

ripple_carry_counter rl(q, clk, reset);
// Control the clk signal that drives the design block.Cycle time = l0
initial
clk = 1'b0; //set clk to 0
always
# 5 clk = ~clk; //toggle clk every 5 time units
// Control the reset signal that drives the design block
// reset is asserted from 0 to 20 and from 200 to 220.
initial
begin
reset = 1'b1;
#15 reset = 1'b0;
#180 reset = 1'b1;
#10 reset = 1'b0;
#20 $finish; //terminate the simulation
end
// Monitor the outputs
initial
$monitor($time, " Output q =%d", q);
endmodule