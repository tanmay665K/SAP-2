module pc_tb;

reg clk, rst, inc, jmp;
reg [15:0] jmp_addr;
wire [15:0] addr;

pc uut(.clk(clk), .rst(rst), .inc(inc), .jmp(jmp), .jmp_addr(jmp_addr), .addr(addr));

always #5 clk = ~clk;

initial begin
    $dumpfile("pc.vcd");
    $dumpvars(0, pc_tb);
    clk = 0; rst = 0;
    #1 $display("=== 1. Signal Initialization ===");
    clk = 1; rst = 0; inc = 0; jmp = 0; jmp_addr = 16'h0000;
    $display("Time = %t, Clock = %d, Reset = %d", $time, clk, rst);
    #10;
    $display("=== 2. System Reset ===");
    @(posedge clk);
    rst = 1;
    $display("Time = %t, Reset = %d, Address = %d, Inc. = %d", $time, rst, addr, inc);
    #10 $display ("=== 3. PC Increment ===");
    rst = 0; inc = 1;
    @(posedge clk);
    repeat(20) begin
        $display("Time = %t, Address = %h, Inc = %d", $time, addr, inc);
        #10;
    end
    #20 $display("=== 4. Jump Address ===");
    inc = 0; jmp = 1; jmp_addr = 16'h1A26;
    #5 $display("Time = %t, Jump = %b, Jump Address = %h, Address = %h (Expected = 1A26)", $time, jmp, jmp_addr, addr);
    #10 jmp_addr = 16'h2D41;
    #5 $display("Time = %t, Jump = %b, Jump Address = %h, Address = %h (Expected = 2D41)", $time, jmp, jmp_addr, addr);
    #10 jmp_addr = 16'hA123;
    #5 $display("Time = %t, Jump = %b, Jump Address = %h, Address = %h (Expected = A123)", $time, jmp, jmp_addr, addr);

    #10 $display("Testbench Completed");
    @(posedge clk);
    rst = 1; 
    #10 $display("Time = %t, Address = %h, Reset = %b", $time, addr, rst);

    #50 $finish;
end
endmodule