module pmac (
    input clk,
    input rst_n,
    input clk_en,
    input [7:0] a,
    input [7:0] b,
    output reg [19:0] out
);

    reg [15:0] product_reg; 

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            product_reg <= 16'b0;
        end else if (clk_en) begin
            product_reg <= a * b;
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            out <= 20'b0;
        end else if (clk_en) begin
            out <= out + product_reg;
        end
    end

endmodule