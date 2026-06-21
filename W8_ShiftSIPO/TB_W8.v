module left_sipo();

    reg clk, rst, sr_in;
    wire [3:0] pr_out;

    sipo mod1(
        .clk(clk),
        .rst(rst),
        .sr_in(sr_in),
        .pr_out(pr_out)
    );


    always #50 clk=~clk;

    initial begin

        clk=1'b0;
        rst=1'b0;
        sr_in=1'b0;

        #100
        rst=1;

        sr_in=1;
        #100;
        sr_in=0;
        #100;
        sr_in=1;
        #100;
        sr_in=0;
        #100;

        #200;
        $finish;

    end


    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0);
    end

    initial begin

        $monitor("time=%0t, clk=%b, rst=%b, sr_in=%b, pr_out=%b, pr_out=%d", $time, clk, rst, sr_in, pr_out, pr_out);

    end

endmodule   