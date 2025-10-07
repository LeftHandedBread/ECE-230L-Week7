module twos_compliment (
    input [7:0] I,
    output [7:0] O
    );
    
    wire Carry[7:0];
    genvar i;
    

    full_adder c0 (
        .A(~I[0]),
        .B(1'b1), // clamp to 1 (add 1)
        .Cin(1'b0), // clamp to 0
        .Y(O[0]),
        .Cout(Carry[0])
    );
    
    generate 
        for (i = 1; i <= 7; i = i + 1) begin
            full_adder ci (
                .A(~I[i]),
                .B(1'b0), // clamp to 0
                .Cin(Carry[i-1]),
                .Y(O[i]),
                .Cout(Carry[i])
            );
        end
    endgenerate
    
endmodule