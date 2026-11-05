module Reg2R (
	input C,
	output reg [8:0] Q
);

initial Q = 9'b100000000;

always @(posedge C)
	if (Q == 9'd0)
		Q <= 9'b100000000;
	else
		Q <= {Q[1:0], Q[8:2]};

endmodule
