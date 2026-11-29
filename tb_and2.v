`timescale 1ns/1ps

module tb_and2;
    reg  [1:0] a, b;
    wire [1:0] y;

    // Instantiate your 2-bit AND gate
    and2 dut (
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        // Tell vvp where to save the waveform file and which signals to record
        $dumpfile("sim/and2.vcd");
        $dumpvars(0, tb_and2);

        a = 2'b00; b = 2'b00; #10;
        $display("t=%0t | a=%b b=%b -> y=%b", $time, a, b, y);

        a = 2'b01; b = 2'b11; #10;
        $display("t=%0t | a=%b b=%b -> y=%b", $time, a, b, y);

        a = 2'b10; b = 2'b11; #10;
        $display("t=%0t | a=%b b=%b -> y=%b", $time, a, b, y);

        a = 2'b11; b = 2'b10; #10;
        $display("t=%0t | a=%b b=%b -> y=%b", $time, a, b, y);

        a = 2'b11; b = 2'b11; #10;
        $display("t=%0t | a=%b b=%b -> y=%b", $time, a, b, y);

        $finish;
    end
endmodule
