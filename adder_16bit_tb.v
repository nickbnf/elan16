// Test bench for adder_4bit.v

`timescale 1ns/1ns
module adder_16bit_tb;
  reg [15:0] a;
  reg [15:0] b;
  wire [15:0] sum;
  wire carry;

  adder_16bit dut (
    .a     (a),
    .b     (b),
    .sum   (sum),
    .carry (carry)
  );

  integer errors = 0;
  integer tests = 0;
  integer i, j;

  task check;
    input [15:0] in_a;
    input [15:0] in_b;
    input [16:0] expected;
    begin
      a = in_a;
      b = in_b;
      #10;
      // $display("%b + %b = %b%b", a, b, carry, sum);
      if ({carry, sum} !== expected) begin
        $display("    ^ wrong, expected %b", expected);
        errors = errors + 1;
      end
      tests = tests + 1;
    end
  endtask

  initial begin
    $dumpfile("adder_16bit_tb.vcd");
    $dumpvars(0, adder_16bit_tb);

    for (i = 0; i <= 16'hFFFF; i = i + 500) begin
        for (j = 0; j <= 16'hFFFF; j = j + 500) begin
            check(i, j, i+j);
        end
    end

    if (errors == 0) begin
      $display("PASS: %0d additions checked", tests);
      $finish;
    end else begin
      $display("FAIL: %0d wrong addition(s) out of %0d", errors, tests);
      $fatal;
    end
  end
endmodule
