module reg_a(
    input clk, rst, load, en,
    inout [7:0] bus,
    output [7:0] a_out
);

reg [7:0] a_data;

initial begin
  a_data = 8'h00;
end
always @ (posedge clk) begin
    if (rst) begin
        a_data <= 8'h00;
    end
    else if (load) begin
        a_data <= bus;
    end
end

assign a_out = a_data;

assign bus = en ? a_data : 8'bz;



endmodule
