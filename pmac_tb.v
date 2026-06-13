`timescale 1ns / 1ps

module pmac_tb();

    reg clk;
    reg rst_n;
    reg clk_en;
    reg [7:0] a;
    reg [7:0] b;

    wire [19:0] out;

    pmac uut (
        .clk(clk),
        .rst_n(rst_n),
        .clk_en(clk_en),
        .a(a),
        .b(b),
        .out(out)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst_n = 0;
        clk_en = 0;
        a = 0;
        b = 0;

        #15;
        rst_n = 1;
        clk_en = 1;

        a = 8'd2;
        b = 8'd3;
        #10;

        a = 8'd4;
        b = 8'd5;
        #10;

        clk_en = 0;
        a = 8'd10;
        b = 8'd10;
        #10;

        clk_en = 1;
        #10;

        #20;
        $finish;
    end

endmodule