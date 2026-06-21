module pipo(
    input clk,
    input rst,
    input load,
    input [3:0] pr_in,
    output [3:0] pr_out
);

    reg [3:0] temp;

    always @(posedge clk or negedge rst) begin
        if(!rst)
            temp <= 4'b0000;
        else if(load)
            temp <= pr_in;
        else
            temp <= temp;   // hold value
    end

    assign pr_out = temp;

endmodule