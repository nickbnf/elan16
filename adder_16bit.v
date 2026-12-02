module adder_16bit (
  input  wire [15:0] a,
  input  wire [15:0] b,
  output wire [15:0] sum,
  output wire carry
);
    wire [15:0] internal_carry;

    half_adder A0 (
        .a       (a[0]),
        .b       (b[0]),
        .sum     (sum[0]),
        .carry   (internal_carry[0])
    );

    full_adder A1 (
        .carry_in (internal_carry[0]),
        .a        (a[1]),
        .b        (b[1]),
        .sum      (sum[1]),
        .carry    (internal_carry[1])
    );

    full_adder A2 (
        .carry_in (internal_carry[1]),
        .a        (a[2]),
        .b        (b[2]),
        .sum      (sum[2]),
        .carry    (internal_carry[2])
    );

    full_adder A3 (
        .carry_in (internal_carry[2]),
        .a        (a[3]),
        .b        (b[3]),
        .sum      (sum[3]),
        .carry    (internal_carry[3])
    );

    full_adder A4 (
        .carry_in (internal_carry[3]),
        .a        (a[4]),
        .b        (b[4]),
        .sum      (sum[4]),
        .carry    (internal_carry[4])
    );

    full_adder A5 (
        .carry_in (internal_carry[4]),
        .a        (a[5]),
        .b        (b[5]),
        .sum      (sum[5]),
        .carry    (internal_carry[5])
    );

    full_adder A6 (
        .carry_in (internal_carry[5]),
        .a        (a[6]),
        .b        (b[6]),
        .sum      (sum[6]),
        .carry    (internal_carry[6])
    );

    full_adder A7 (
        .carry_in (internal_carry[6]),
        .a        (a[7]),
        .b        (b[7]),
        .sum      (sum[7]),
        .carry    (internal_carry[7])
    );

    full_adder A8 (
        .carry_in (internal_carry[7]),
        .a        (a[8]),
        .b        (b[8]),
        .sum      (sum[8]),
        .carry    (internal_carry[8])
    );

    full_adder A9 (
        .carry_in (internal_carry[8]),
        .a        (a[9]),
        .b        (b[9]),
        .sum      (sum[9]),
        .carry    (internal_carry[9])
    );

    full_adder A10 (
        .carry_in (internal_carry[9]),
        .a        (a[10]),
        .b        (b[10]),
        .sum      (sum[10]),
        .carry    (internal_carry[10])
    );

    full_adder A11 (
        .carry_in (internal_carry[10]),
        .a        (a[11]),
        .b        (b[11]),
        .sum      (sum[11]),
        .carry    (internal_carry[11])
    );

    full_adder A12 (
        .carry_in (internal_carry[11]),
        .a        (a[12]),
        .b        (b[12]),
        .sum      (sum[12]),
        .carry    (internal_carry[12])
    );

    full_adder A13 (
        .carry_in (internal_carry[12]),
        .a        (a[13]),
        .b        (b[13]),
        .sum      (sum[13]),
        .carry    (internal_carry[13])
    );

    full_adder A14 (
        .carry_in (internal_carry[13]),
        .a        (a[14]),
        .b        (b[14]),
        .sum      (sum[14]),
        .carry    (internal_carry[14])
    );

    full_adder A15 (
        .carry_in (internal_carry[14]),
        .a        (a[15]),
        .b        (b[15]),
        .sum      (sum[15]),
        .carry    (carry)
    );
endmodule
