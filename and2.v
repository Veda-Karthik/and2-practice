// 2-bit bitwise AND gate (combinational)
module and2 (
    input  wire [1:0] a,
    input  wire [1:0] b,
    output wire [1:0] y
);
    assign y = a & b; // Bitwise AND across bits [1:0]
endmodule