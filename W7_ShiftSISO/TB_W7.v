module left_siso();

    reg clk, rst, sr_in;
    wire sr_out;

    siso dut(
        clk,
        rst,
        sr_in,
        sr_out
    );

    always #50 clk = ~clk;

    initial begin

        clk = 1'b0;
        rst = 1'b0;
        sr_in = 1'b0;

        #100;
        rst = 1'b1;

        sr_in = 1;
        #100;
        sr_in = 0;
        #100;
        sr_in = 1;
        #100;
        sr_in = 1;
        #100;

        #300;
        $finish;

    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0);
    end

    initial begin
        $monitor("clk= %b, rst= %b, serial_in= %b, serial_out= %b", clk, rst, sr_in, sr_out);
    end

endmodule