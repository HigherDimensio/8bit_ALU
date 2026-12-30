module tb;
    byte a = 120;
    byte b = 127;
    shortint c;
    bit [1:0] op = 2;

  alu dut (.*);

  initial begin
    $dumpfile("tb.vcd");
    $dumpvars(0, tb);

    for (int i=0; i<10; i++) begin
        $monitor("%0t %0d %0d %b %0d", $time, a, b, op, c);
        #10 a++;

    end


    #10 $finish;
  end
endmodule