module memory #(
	parameter ADDR_WIDTH = 10,
	parameter DATA_WIDTH = 32,
	parameter DEPTH = 1024
) (
	input wire clk,
	input wire reset,
	input wire read_enable,
	input wire write_enable,
	input wire [ADDR_WIDTH-1:0] addr,
	input wire [DATA_WIDTH-1:0] data_in,
	output reg [DATA_WIDTH-1:0] data_out
);
	function integer clog2;
		input integer value;
		integer i;
		begin
			value = value - 1;
			for (i = 0; value > 0; i = i + 1)
				value = value >> 1;
			clog2 = i;
		end
	endfunction

	localparam INDEX_WIDTH = clog2(DEPTH);

	reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];
	wire [INDEX_WIDTH-1:0] addr_index;
	integer idx;

	assign addr_index = addr[INDEX_WIDTH-1:0];

	always @(posedge clk or posedge reset) begin
		if (reset) begin
			for (idx = 0; idx < DEPTH; idx = idx + 1)
				mem[idx] <= {DATA_WIDTH{1'b0}};
		end else if (write_enable) begin
			mem[addr_index] <= data_in;
		end
	end

	always @(*) begin
		if (read_enable)
			data_out = mem[addr_index];
		else
			data_out = {DATA_WIDTH{1'b0}};
	end
endmodule
