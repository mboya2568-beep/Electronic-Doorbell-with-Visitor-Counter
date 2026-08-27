module doorbell_visitor_counter (
    input  wire       clk,
    input  wire       reset,
    input  wire       doorbell,
    input  wire       visitor,
    output reg        bell,
    output reg [7:0]  visitor_count
);

    // Doorbell control
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            bell <= 1'b0;
        end
        else begin
            bell <= doorbell;
        end
    end

    // Visitor counter
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            visitor_count <= 8'd0;
        end
        else if (visitor) begin
            if (visitor_count < 8'd255)
                visitor_count <= visitor_count + 1'b1;
        end
    end

endmodule