module full_adder(
    input wire carry_in,
    input wire a,
    input wire b,
    output wire sum,
    output wire carry
);
    wire sum_ab;
    wire carry_ab;

    half_adder add_ab (
        .a       (a),
        .b       (b),
        .sum     (sum_ab),
        .carry   (carry_ab)
    );

    half_adder add_carry (
        .a       (carry_in),
        .b       (sum_ab),
        .sum     (sum),
        .carry   (carry_carry)
    );

    assign carry = carry_carry ^ carry_ab;
endmodule
