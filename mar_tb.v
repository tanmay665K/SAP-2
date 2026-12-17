module mar_tb;
    reg clk, rst, load;
    reg [15:0] addr;
    wire [15:0] out;
    
    mar uut(.clk(clk), .rst(rst), .load(load), .addr(addr), .out(out));
    
    always #5 clk = ~clk;
    
    initial begin
        $dumpfile("mar.vcd");
        $dumpvars(0, mar_tb);
        
        $display("=== MAR Testbench Start ===");
        
        // Initialize all signals
        clk = 0; rst = 0; load = 0; addr = 16'h0000;
        
        $display("=== 1. Apply Reset ===");
        rst = 1;
        @(posedge clk);
        $display("Time=%0t: Reset applied, Output=%h (Expected=0000)", $time, out);
        
        $display("=== 2. Release Reset ===");
        rst = 0;
        @(posedge clk);
        $display("Time=%0t: Reset released, Output=%h (Expected=0000)", $time, out);
        
        $display("=== 3. Load Address 1234h ===");
        load = 1; 
        addr = 16'h1234;
        @(posedge clk);  // Wait for clock edge to load
        #1;  // Small delay for combinational logic
        $display("Time=%0t: Address=%h, Output=%h (Expected=1234)", $time, addr, out);
        
        $display("=== 4. Load Address A023h ===");
        addr = 16'hA023;
        @(posedge clk);  // Wait for clock edge to load
        #1;
        $display("Time=%0t: Address=%h, Output=%h (Expected=A023)", $time, addr, out);
        
        $display("=== 5. Load Address BC42h ===");
        addr = 16'hBC42;
        @(posedge clk);  // Wait for clock edge to load
        #1;
        $display("Time=%0t: Address=%h, Output=%h (Expected=BC42)", $time, addr, out);
        
        $display("=== 6. Disable Load (Hold Test) ===");
        load = 0;
        addr = 16'hFFFF;  // Different address, but load disabled
        @(posedge clk);
        #1;
        $display("Time=%0t: Load disabled, Address=%h, Output=%h (Expected=BC42)", $time, addr, out);
        
        $display("=== 7. Test Reset During Operation ===");
        load = 1;
        addr = 16'h5555;
        rst = 1;  // Reset while trying to load
        @(posedge clk);
        #1;
        $display("Time=%0t: Reset during load, Output=%h (Expected=0000)", $time, out);
        
        rst = 0;  // Clean up
        load = 0;
        
        $display("=== MAR Testbench Complete ===");
        #20;
        $finish;
    end
    
    // Monitor for continuous tracking
    initial begin
        $monitor("Time=%0t: clk=%b rst=%b load=%b addr=%h out=%h", 
                 $time, clk, rst, load, addr, out);
    end
    
endmodule