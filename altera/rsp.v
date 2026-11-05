module rsp (
	input [8:0] Q,
	output reg [2:0] Y
);

always @(*)
	case (Q)
		9'b100000000: Y = 3'b100;
		9'b001000000: Y = 3'b010;
		9'b000010000: Y = 3'b001;
		9'b000000100: Y = 3'b010;
		9'b000000001: Y = 3'b100;
		9'b010000000: Y = 3'b001;
		9'b000100000: Y = 3'b010;
		9'b000001000: Y = 3'b100;
		9'b000000010: Y = 3'b010;
		default:      Y = 3'b000;
	endcase

endmodule
