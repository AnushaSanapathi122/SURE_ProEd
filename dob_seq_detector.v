//detecting 01101100
module seq_d(
input clk,
input rst,
input in,
output reg out
);
reg [2:0]state, nextstate;
localparam s0=3'd0;
localparam s1=3'd1;
localparam s2=3'd2;
localparam s3=3'd3;
localparam s4=3'd4;
localparam s5=3'd5;
localparam s6=3'd6;
localparam s7=3'd7;

//next_state transition logic
always @(*) begin
    case (state)
        s0: nextstate = in ? s0 : s1;
        s1: nextstate = in ? s2 : s1;
        s2: nextstate = in ? s3 : s1;
        s3: nextstate = in ? s0 : s4;
        s4: nextstate = in ? s5 : s1;
        s5: nextstate = in ? s6 : s1;
        s6: nextstate = in ? s0 : s7;
        s7: nextstate = in ? s5 : s1;

        default: nextstate = s0;
    endcase
end

always@(posedge clk) begin
if (rst==1'b1) begin
state<=s0;
end
else begin
state<=nextstate;
end
end

//output assignment
always @(*) begin
out = (state==s7)&&(!in);
end
endmodule
