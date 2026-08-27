`timescale 1ns/1ps

module tb_doorbell_visitor_counter;

    reg clk;
    reg reset;
    reg doorbell;
    reg visitor;

    wire bell;
    wire [7:0] visitor_count;

    doorbell_visitor_counter uut (
        .clk(clk),
        .reset(reset),
        .doorbell(doorbell),
        .visitor(visitor),
        .bell(bell),
        .visitor_count(visitor_count)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        doorbell = 0;
        visitor = 0;

        // Reset
        #10;
        reset = 0;

        // Visitor 1 presses doorbell
        #10;
        doorbell = 1;
        visitor = 1;

        #10;
        doorbell = 0;
        visitor = 0;

        // Visitor 2
        #10;
        doorbell = 1;
        visitor = 1;

        #10;
        doorbell = 0;
        visitor = 0;

        // Visitor 3
        #10;
        doorbell = 1;
        visitor = 1;

        #10;
        doorbell = 0;
        visitor = 0;

        #20;
        $finish;
    end

    initial begin
        $monitor("Time=%0t | Doorbell=%b | Visitor=%b | Bell=%b | Visitor Count=%d",
                 $time, doorbell, visitor, bell, visitor_count);
    end

endmodule