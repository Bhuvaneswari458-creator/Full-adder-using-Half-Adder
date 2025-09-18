module half_adder_gate(input a, b, output sum, carry);
 xor(sum, a, b);
 and(carry, a, b);
endmodule

module full_adder_gate(input a, b, cin, output sum, carry);
 wire s, c1, c2;
 half_adder_gate ha0(.a(a), .b(b), .sum(s), .carry(c1));
 half_adder_gate ha1(.a(s), .b(cin), .sum(sum), .carry(c2));
 or(carry, c1, c2);
endmodule

module half_adder_df(input a, b, output sum, carry);
 assign sum = a ^ b;
 assign carry = a & b;
endmodule

module full_adder_df(input a, b, cin, output sum, carry);
 wire s, c1, c2;
 half_adder_df ha0(.a(a), .b(b), .sum(s), .carry(c1));
 half_adder_df ha1(.a(s), .b(cin), .sum(sum), .carry(c2));
 assign carry = c1 | c2;
endmodule

module half_adder_behav(input a, b, output reg sum, carry);
 always @(*)begin
     sum=a^b;
     carry=a&b;
 end
 endmodule

module full_adder_behav(input a, b, cin, output sum, output reg carry);
 wire s, c1, c2;
 half_adder_behav ha0(.a(a), .b(b), .sum(s), .carry(c1));
 half_adder_behav ha1(.a(s), .b(cin), .sum(sum), .carry(c2));
 always @(*)begin
   carry = c1 | c2;
 end
endmodule
