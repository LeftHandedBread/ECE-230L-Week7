module ones_compliment (
    input [3:0] A,
    input [3:0] B,
    output [3:0] Y
);
    
    wire out[3:0];
    wire Carry[6:0];
    wire[3:0] AplusB;
    
    full_adder c0 (
        .A(A[0]),
        .B(B[0]),
        .Cin(1'b0),
        .Y(AplusB[0]),
        .Cout(Carry[0])
    );
    
    full_adder c1 (
        .A(A[1]),
        .B(B[1]),
        .Cin(Carry[0]),
        .Y(AplusB[1]),
        .Cout(Carry[1])
    );
    
    full_adder c2 (
        .A(A[2]),
        .B(B[2]),
        .Cin(Carry[1]),
        .Y(AplusB[2]),
        .Cout(Carry[2])
    );
    full_adder c3 (
        .A(A[3]),
        .B(B[3]),
        .Cin(Carry[2]),
        .Y(AplusB[3]),
        .Cout(Carry[3])
    );
    
    
    full_adder c4 (
        .A(AplusB[0]),
        .B(1'b0),
        .Cin(Carry[3]),
        .Y(Y[0]),
        .Cout(Carry[4])
    );
    
    full_adder c5 (
        .A(AplusB[1]),
        .B(1'b0),
        .Cin(Carry[4]),
        .Y(Y[1]),
        .Cout(Carry[5])
    );
    
    full_adder c6 (
        .A(AplusB[2]),
        .B(1'b0),
        .Cin(Carry[5]),
        .Y(Y[2]),
        .Cout(Carry[6])
    );
    full_adder c7 (
        .A(AplusB[3]),
        .B(1'b0),
        .Cin(Carry[6]),
        .Y(Y[3])
    );
    
    
//    genvar i;
//    generate 
//        for (i = 1; i <= 3; i = i + 1) begin
//            full_adder ci (
//                .A(A[i]),
//                .B(B[i]), // clamp to 0
//                .Cin(Carry[i-1]),
//                .Y(Y[i]),
//                .Cout(out[i])
//            );
//        end
//    endgenerate
    
endmodule
    