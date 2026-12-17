
module tb_seq_d;

reg in, clk, rst;
wire out;
integer i;

seq_d dut (.clk(clk), .in(in), .rst(rst), .out(out));

initial clk = 1'b0;
always #5 clk = ~clk;

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_seq_d);
end

initial begin
    rst = 1;
    in = 0;

    #10 rst = 0;

  for (i = 0; i < 100; i = i + 1) begin
    @(negedge clk);
    in = $random;
end

end
always @(posedge clk)
    if (out)
        $display("Pattern 01101100 detected at time %0t", $time);

endmodule
