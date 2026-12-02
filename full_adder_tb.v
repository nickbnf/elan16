// Test bench for full_adder.v

`timescale 1ns/1ns
module full_adder_tb;
    reg c;
    reg a;
    reg b;
    wire sum;
    wire carry;

    full_adder dut (
        .carry_in (c),
        .a        (a),
        .b        (b),
        .sum      (sum),
        .carry    (carry)
    );

    integer errors = 0;

    task check;
        input       carry_in;
        input       in_a;
        input       in_b;
        input [1:0] expected;
        begin
            c = carry_in;
            a = in_a;
            b = in_b;
            #10;
            $display("%b + %b + %b = %b%b", c, a, b, carry, sum);
            if ({carry, sum} !== expected) begin
                $display("    ^ wrong, expected %b", expected);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("full_adder_tb.vcd");
        $dumpvars(0, full_adder_tb);

        check(0, 0, 0, 2'b00);
        check(0, 0, 1, 2'b01);
        check(0, 1, 0, 2'b01);
        check(0, 1, 1, 2'b10);
        check(1, 0, 0, 2'b01);
        check(1, 0, 1, 2'b10);
        check(1, 1, 0, 2'b10);
        check(1, 1, 1, 2'b11);

        if (errors == 0) begin
            $display("PASS: full_adder, 8 additions checked");
            $finish;
        end else begin
            $display("FAIL: full_adder %0d wrong addition(s) out of 8", errors);
            $fatal;
        end
    end
endmodule
