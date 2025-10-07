module half_sub (
    input A,
    input B,
    output Y,
    output B_out
    );
    
    assign Y =  A ^ B;
    assign B_out = (~A & B);
    
    
endmodule