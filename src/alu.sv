module alu (
    input  logic [7:0]  a, b,
    input  logic [1:0]  op,
    output logic [15:0] c
);
    always_comb begin
        case (op)
            2'd0: c = $signed(a) + $signed(b);
            2'd1: c = $signed(a) - $signed(b);
            2'd2: c = $signed(a) * $signed(b);
            2'd3: c = $signed(a) / $signed(b);
        endcase
    end
endmodule