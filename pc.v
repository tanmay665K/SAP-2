module pc(
    input clk, rst, inc, jmp,
    input [15:0] jmp_addr,
    output [15:0] addr
);
reg [15:0] address;

always @ (posedge clk or posedge rst) begin
    if(rst) begin
        address <= 16'h0000;
    end
    else if (inc) begin
        address <= address + 1;
    end
    else if (jmp) begin
        address <= jmp_addr;
    end
end

assign addr = address;

endmodule