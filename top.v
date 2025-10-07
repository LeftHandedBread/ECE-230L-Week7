module top (
    input [9:0] sw,
    output [13:0] led
    );
    
    half_sub c0 (
        .A(sw[0]),
        .B(sw[1]),
        .Y(led[0]),
        .B_out(led[1])
    );
    
    ones_compliment c1 (
        .A(sw[5:2]),
        .B(sw[9:6]),
        .Y(led[5:2])
    );
    
    twos_compliment c2 (
        .I(sw[9:2]),
        .O(led[13:6])
        );

endmodule