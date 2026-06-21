module left_piso();

    reg clk, rst, load;
    reg [3:0] pr_in;
    wire sr_out;

    piso mod1(
        .clk(clk),
        .rst(rst),
        .load(load),
        .pr_in(pr_in),
        .sr_out(sr_out)
    );

    always #50 clk = ~clk;

    initial begin

        clk  = 1'b0;
        rst  = 1'b0;
        load = 1'b0;
        pr_in = 4'b0000;

        #100;
        rst = 1'b1;

        // Load parallel data
        load = 1'b1;
        pr_in = 4'b1010;
        #100;

        // Start shifting out
        load = 1'b0;
        #400;

        $finish;

    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0);
    end

    initial begin
        $monitor("time=%0t, clk=%b, rst=%b, load=%b, pr_in=%b, sr_out=%b",
                 $time, clk, rst, load, pr_in, sr_out);
    end

endmodule