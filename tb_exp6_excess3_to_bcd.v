module tb_exp6();
    reg  [3:0] x;
    wire [3:0] b;
    excess3_to_bcd uut(x, b);
    initial
    begin
        $dumpfile("exp6.vcd");
        $dumpvars(0, tb_exp6);
        // Excess-3 codes 0011 to 1100 correspond to BCD 0000 to 1001
        x=4'b0011; #10;  // BCD 0
        x=4'b0100; #10;  // BCD 1
        x=4'b0101; #10;  // BCD 2
        x=4'b0110; #10;  // BCD 3
        x=4'b0111; #10;  // BCD 4
        x=4'b1000; #10;  // BCD 5
        x=4'b1001; #10;  // BCD 6
        x=4'b1010; #10;  // BCD 7
        x=4'b1011; #10;  // BCD 8
        x=4'b1100; #10;  // BCD 9
        $finish;
    end
endmodule
