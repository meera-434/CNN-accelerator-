module mac (
    input clk,
    input rst_n,
    input clk_en,
    input [7:0] a,
    input [7:0] b,
    output reg [19:0] out
);

    wire [15:0] product;
    assign product = a * b;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            out <= 20'b0;
        end else if (clk_en) begin
            out <= out + product;
        end
    end

endmodule