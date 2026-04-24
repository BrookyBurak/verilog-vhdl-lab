module xor_gate(
    input wire a,
    input wire b,
    output wire y
);
    assign y = a ^ b;
endmodule

module xor_gate_tb;
    reg a;
    reg b;
    wire y;

    xor_gate uut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $display("time a b y");
        $display("----------");

        a = 1'b0; b = 1'b0; #5;
        $display("%0t   %b %b %b", $time, a, b, y);

        a = 1'b0; b = 1'b1; #5;
        $display("%0t   %b %b %b", $time, a, b, y);

        a = 1'b1; b = 1'b0; #5;
        $display("%0t   %b %b %b", $time, a, b, y);

        a = 1'b1; b = 1'b1; #5;
        $display("%0t   %b %b %b", $time, a, b, y);

        $finish;
    end
endmodule
