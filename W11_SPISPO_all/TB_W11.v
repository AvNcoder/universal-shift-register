module left_spispo();

    reg [1:0] sel;
    reg clk, rst, load, sr_in;
    reg [3:0] pr_in;

    wire sr_out;
    wire [3:0] pr_out;

    spispo mod1(
        .sel(sel),
        .clk(clk),
        .rst(rst),
        .load(load),
        .sr_in(sr_in),
        .pr_in(pr_in),
        .sr_out(sr_out),
        .pr_out(pr_out)
    );

    always #50 clk = ~clk;

    initial begin

        clk   = 1'b0;
        rst   = 1'b0;
        load  = 1'b0;
        sr_in = 1'b0;
        pr_in = 4'b0000;
        sel   = 2'b00;

        #100;
        rst = 1'b1;

        // SISO 1010
        sel = 2'b00;
        sr_in = 1; #100;
        sr_in = 0; #100;
        sr_in = 1; #100;
        sr_in = 0; #100;

        #500;
        // SIPO 1101
        sel = 2'b01;
        sr_in = 1; #100;
        sr_in = 1; #100;
        sr_in = 0; #100;
        sr_in = 1; #100;

        #500;
        // PISO 1010
        sel = 2'b10;
        load = 1'b1;
        pr_in = 4'b1010;
        #100;

        load = 1'b0;
        #400;

        #500;
        // PIPO 1100
        sel = 2'b11;
        load = 1'b1;
        pr_in = 4'b1100;
        #100;

        load = 1'b0;
        #200;

        $finish;

    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0);
    end

    initial begin
        $monitor("time=%0t, sel=%b, clk=%b, rst=%b, load=%b, sr_in=%b, pr_in=%b, sr_out=%b, pr_out=%b",
                 $time, sel, clk, rst, load, sr_in, pr_in, sr_out, pr_out);
    end

endmodule