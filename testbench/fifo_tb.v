
`timescale 1ns/1ps

module fifo_tb;

    reg clk, rst, wr_en, rd_en;
    reg [7:0] data_in;

    wire [7:0] data_out;
    wire full, empty;

    integer pass_count = 0;
    integer fail_count = 0;

    fifo uut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    always #5 clk = ~clk;

    task write_data;
        input [7:0] value;
        begin
            @(negedge clk);
            wr_en = 1;
            rd_en = 0;
            data_in = value;
            @(posedge clk);
            #1;
        end
    endtask

    task read_data;
        input [7:0] expected;
        begin
            @(negedge clk);
            wr_en = 0;
            rd_en = 1;
            @(posedge clk);
            #1;

            if (data_out === expected) begin
                $display("PASS: Expected %h, Got %h",
                         expected, data_out);
                pass_count = pass_count + 1;
            end
            else begin
                $display("FAIL: Expected %h, Got %h",
                         expected, data_out);
                fail_count = fail_count + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("fifo.vcd");
        $dumpvars(0, fifo_tb);

        clk = 0;
        rst = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;

        @(posedge clk);
        #1;
        rst = 0;

        if (empty && !full) begin
            $display("PASS: Reset test");
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: Reset test");
            fail_count = fail_count + 1;
        end

        write_data(8'h11);
        write_data(8'h22);
        write_data(8'h33);

        @(negedge clk);
        wr_en = 0;

        read_data(8'h11);
        read_data(8'h22);
        read_data(8'h33);

        @(negedge clk);
        rd_en = 0;

        @(posedge clk);
        #1;

        if (empty) begin
            $display("PASS: Empty flag test");
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: Empty flag test");
            fail_count = fail_count + 1;
        end

        write_data(8'hA0);
        write_data(8'hA1);
        write_data(8'hA2);
        write_data(8'hA3);
        write_data(8'hA4);
        write_data(8'hA5);
        write_data(8'hA6);
        write_data(8'hA7);

        @(negedge clk);
        wr_en = 0;

        @(posedge clk);
        #1;

        if (full) begin
            $display("PASS: Full flag test");
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: Full flag test");
            fail_count = fail_count + 1;
        end

        read_data(8'hA0);
        read_data(8'hA1);
        read_data(8'hA2);
        read_data(8'hA3);
        read_data(8'hA4);
        read_data(8'hA5);
        read_data(8'hA6);
        read_data(8'hA7);

        @(negedge clk);
        rd_en = 0;

        #10;

        $display("----------------------");
        $display("TOTAL PASS = %0d", pass_count);
        $display("TOTAL FAIL = %0d", fail_count);
        $display("----------------------");

        $finish;
    end

endmodule
