module mar(
    input clk, rst, load,
    input [15:0] addr,
    output [15:0] out
);

reg [15:0] out_addr;

always @ (posedge clk or posedge rst) begin
  if(rst) begin
    out_addr <= 16'h000;
  end
  else if (load) begin
    out_addr <= addr;
  end
end

assign out = out_addr;

endmodule