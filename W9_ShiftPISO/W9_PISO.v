module piso (
    input clk,
    input rst,
    input load,
    input [3:0] pr_in,
    output sr_out
);


    reg [3:0] temp;
    
    always @(posedge clk or negedge rst) begin
        if(!rst)
            temp<= 4'b0000;
        else
            if(load)
                temp<= pr_in;
            else
                temp<= {temp[2:0], 1'b0};
    end

    assign sr_out=temp[3];


endmodule