module tb_reg_a;

    // Testbench signals
    reg clk, rst, load, en;
    wire [7:0] bus;
    wire [7:0] a_out;
    
    // Control for driving the bus
    reg drive_bus;
    reg [7:0] bus_data;
    
    // Drive bus when needed, otherwise high-z
    assign bus = drive_bus ? bus_data : 8'bz;
    
    // Instantiate the module
    reg_a dut (
        .clk(clk), .rst(rst), .load(load), 
        .en(en), .bus(bus), .a_out(a_out)
    );
    
    // Clock
    always #5 clk = ~clk;
    
    initial begin
        // Initialize
        clk = 0; rst = 0; load = 0; en = 0;
        drive_bus = 0; bus_data = 0;
        #10;
        
        $display("=== Test 1: Reset ===");
        rst = 1; #10; rst = 0; #10;
        $display("After reset: a_out = %h", a_out);
        
        $display("\n=== Test 2: Load 0xAA ===");
        drive_bus = 1; bus_data = 8'hAA; load = 1;
        #10; load = 0; drive_bus = 0; #10;
        $display("Loaded 0xAA: a_out = %h", a_out);
        
        $display("\n=== Test 3: Enable output ===");
        en = 1; #10;
        $display("Bus driven by module: bus = %h", bus);
        en = 0; #10;
        $display("Bus released: bus = %h", bus);
        
        $display("\n=== Test 4: Load 0x55 ===");
        drive_bus = 1; bus_data = 8'h55; load = 1;
        #10; load = 0; drive_bus = 0; #10;
        $display("Loaded 0x55: a_out = %h", a_out);
        
        $display("\n=== Test 5: Output new value ===");
        en = 1; #10;
        $display("Bus shows new value: bus = %h", bus);
        en = 0; #10;
        
        $display("\n=== Test 6: Load 0xFF ===");
        drive_bus = 1; bus_data = 8'hFF; load = 1;
        #10; load = 0; drive_bus = 0; #10;
        $display("Loaded 0xFF: a_out = %h", a_out);
        
        $display("\n=== Test 7: Reset while holding data ===");
        rst = 1; #10; rst = 0; #10;
        $display("After reset: a_out = %h", a_out);
        
        $display("\n=== Test 8: Load 0x33 ===");
        drive_bus = 1; bus_data = 8'h33; load = 1;
        #10; load = 0; drive_bus = 0; #10;
        $display("Loaded 0x33: a_out = %h", a_out);
        
        $display("\n=== Test 9: Multiple enable/disable cycles ===");
        en = 1; #10;
        $display("Enable 1: bus = %h", bus);
        en = 0; #10;
        $display("Disable 1: bus = %h", bus);
        en = 1; #10;
        $display("Enable 2: bus = %h", bus);
        en = 0; #10;
        
        $display("\n=== Test 10: Load without enable ===");
        drive_bus = 1; bus_data = 8'h77;
        // Note: load = 0, so data shouldn't change
        #10; drive_bus = 0; #10;
        $display("No load signal: a_out = %h (should still be 0x33)", a_out);
        
        $display("\n=== All tests complete ===");
        $finish;
    end

endmodule