module alu (input byte a, b, bit [1:0] op, output shortint c);
    
    always_comb begin;
        if (op == 0)
            c = a + b;
        if (op == 1) 
            c = a - b;
        if (op == 2) 
            c = a * b;
        if (op == 3)
            c = a / b;
    end
endmodule
