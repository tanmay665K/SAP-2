module reg_b(
    input clk, rst, load, en,
    inout [7:0] bus,
    output [7:0] b_out
);

reg [7:0] b_data;

initial begin
  b_data = 8'h00;
end
always @ (posedge clk) begin
    if (rst) begin
        b_data <= 8'h00;
    end
    else if (load) begin
        b_data <= bus;
    end
end

assign b_out = b_data;

assign bus = en ? b_data : 8'bz;

endmodule
