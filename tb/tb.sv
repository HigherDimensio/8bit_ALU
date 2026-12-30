module tb;
    byte a = 0;
    byte b = 0;
    bit [1:0] op = 0;
    shortint c;

  alu dut (.*);

  initial begin
    $dumpfile("tb.vcd");
    $dumpvars(0, tb);

    for (int i=0; i<4; i++) begin
        for (int j=0; j<5; j++) begin
            for (int k=0; k<5; k++) begin
                $monitor("%0t %0d %0d %b %0d", $time, a, b, op, c);
                #10 b += 50;
            end
            #10 a += 50;
        end
        #10 op++;
    end


    #10 $finish;
  end
endmodule