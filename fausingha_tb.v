`include "fausingha_design.v"
module tb;
 reg a, b, cin;
 wire sum_gate, carry_gate;
 wire sum_df, carry_df;
 wire sum_behav, carry_behav;
 integer i;
 full_adder_gate u1(.a(a), .b(b), .cin(cin), .sum(sum_gate), .carry(carry_gate));
 full_adder_df u2(.a(a), .b(b), .cin(cin), .sum(sum_df), .carry(carry_df));
 full_adder_behav u3(.a(a), .b(b), .cin(cin), .sum(sum_behav), .carry(carry_behav));
 initial begin
   $display(" A B Cin | Gatelevel (sum, carry) Dataflow (sum, carry) Behavioral (sum, carry)");
   for(i=0; i<100; i=i+1)begin
       {a, b, cin}=i;#10;
       $display("%b %b %b| %b %b   %b %b   %b %b", a, b, cin, sum_gate, carry_gate, sum_df, carry_df, sum_behav, carry_behav);
   end
 end
 initial begin
    $dumpfile("dump.vcd");
    $dumpvars(1,tb);    
 end
endmodule 
