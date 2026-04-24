// (i) Even Parity Generator
module even_parity_gen(in, p);
    input  [3:0] in;
    output       p;
    assign p = in[3] ^ in[2] ^ in[1] ^ in[0];
endmodule

// (ii) Odd Parity Generator
module odd_parity_gen(in, p);
    input  [3:0] in;
    output       p;
    assign p = ~(in[3] ^ in[2] ^ in[1]) ^ in[0];
endmodule

// (iii) Even Parity Checker
module even_parity_check(in, p, error);
    input  [3:0] in;
    input        p;
    output       error;
    assign error = in[3] ^ in[2] ^ in[1] ^ in[0] ^ p;
endmodule

// (iv) Odd Parity Checker
module odd_parity_check(in, p, error);
    input  [3:0] in;
    input        p;
    output       error;
    assign error = ~(in[3] ^ in[2] ^ in[1] ^ in[0]) ^ p;
endmodule
