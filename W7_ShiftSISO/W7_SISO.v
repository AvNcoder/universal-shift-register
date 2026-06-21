module siso(
    input clk,
    input rst,
    input sr_in,
    output sr_out
);

    reg [3:0] temp;

    always @(posedge clk or negedge rst) begin
        if(!rst)
            temp<=4'b0000;
        else
            temp<={temp[2:0], sr_in};
    end

    assign sr_out=temp[3];

endmodule