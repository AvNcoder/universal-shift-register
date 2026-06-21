module left_pipo();

    reg clk, rst, load;
    reg [3:0] pr_in;
    wire [3:0] pr_out;

    pipo mod1(
        .clk(clk),
        .rst(rst),
        .load(load),
        .pr_in(pr_in),
        .pr_out(pr_out)
    );

    always #50 clk = ~clk;

    initial begin

        clk = 1'b0;
        rst = 1'b0;
        load = 1'b0;
        pr_in = 4'b0000;

        #100;
        rst = 1'b1;

        load = 1'b1;
        pr_in = 4'b1010;
        #100;

        load = 1'b0;
        pr_in = 4'b1111;
        #100;

        load = 1'b1;
        pr_in = 4'b1100;
        #100;

        load = 1'b0;
        pr_in = 4'b0001;
        #100;

        #200;
        $finish;

    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0);
    end

    initial begin

        $monitor("time=%0t, clk=%b, rst=%b, load=%b, pr_in=%b, pr_out=%b",
                 $time, clk, rst, load, pr_in, pr_out);

    end

endmodule