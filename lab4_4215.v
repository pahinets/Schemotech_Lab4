module logic_formulas (
    input wire x1, x2, x3,
    output wire y1, 
    output wire y2
);
    wire m1 = ~x3 & ~x2 & ~x1;
    wire m2 = ~x3 & ~x2 & x1;
    wire m3 = ~x3 & x2 & x1;
    wire m4 = x3 & x2 & x1;
    
    assign y1 = m1 | m2 | m3 | m4;

    wire d1 = x3 | ~x2 | x1;
    wire d2 = ~x3 | x2 | x1;
    wire d3 = ~x3 | x2 | ~x1;
    wire d4 = ~x3 | ~x2 | x1;

    assign y2 = d1 & d2 & d3 & d4;

endmodule