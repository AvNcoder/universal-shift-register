module spispo #(parameter N = 4) (
    input [1:0] sel,
    input clk,
    input rst,
    input load,
    input sr_in,
    input [N-1:0] pr_in,
    output sr_out,
    output [N-1:0] pr_out
);
// sel: mode selector, 00: SISO, 01: SIPO, 10: PISO, 11: PIPO

    reg [N-1:0] temp;

    always @(posedge clk or negedge rst) begin

        if(!rst)
            temp <= {N{1'b0}};
        else
            if(sel==2'b00) begin
                temp <= {temp[N-2:0], sr_in};
            end
            else if(sel==2'b01) begin
                temp <= {temp[N-2:0], sr_in};
            end
            else if(sel==2'b10) begin
                if(load)
                    temp <= pr_in;
                else
                    temp <= {temp[N-2:0], 1'b0};
            end
            else if(sel==2'b11) begin
                if(load)
                    temp <= pr_in;
                else
                    temp <= temp;
            end

    end

    assign pr_out = temp;
    assign sr_out = temp[N-1];

endmodule


// module spispo(
//     input [1:0] sel,
//     input clk,
//     input rst,
//     input load,
//     input sr_in,
//     input [3:0] pr_in,
//     output sr_out,
//     output [3:0] pr_out
// );  // fix 1: semicolon

//     reg [3:0] temp;

//     // fix 2: continuous assigns outside always block
//     assign sr_out = temp[3];
//     assign pr_out = temp;

//     always @(posedge clk or negedge rst) begin
//         if(!rst)
//             temp <= 4'b0000;
//         else begin
//             case(sel)
//                 2'b00: temp <= {temp[2:0], sr_in};        // SISO
//                 2'b01: temp <= {temp[2:0], sr_in};        // SIPO
//                 2'b10: begin                               // PISO
//                     if(load) temp <= pr_in;
//                     else     temp <= {1'b0, temp[3:1]};   // fix 3: shift right, MSB out
//                 end
//                 2'b11: begin                               // PIPO
//                     if(load) temp <= pr_in;
//                     else     temp <= temp;
//                 end
//             endcase
//         end
//     end

// endmodule