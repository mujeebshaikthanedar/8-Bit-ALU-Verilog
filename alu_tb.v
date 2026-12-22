`timescale 1ns/1ps

module alu_tb;

    reg [7:0] A, B;
    reg [2:0] opcode;

    wire [7:0] result;
    wire zero, carry;

    integer pass_count = 0;
    integer fail_count = 0;

    alu uut(
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .zero(zero),
        .carry(carry)
    );

    task check_result;
        input [7:0] expected_result;
        input expected_zero;
        input expected_carry;
        input [100*8:1] test_name;

        begin
            #10;

            if (result === expected_result &&
                zero === expected_zero &&
                carry === expected_carry) begin

                $display("PASS: %0s | Result=%d Zero=%b Carry=%b",
                         test_name, result, zero, carry);

                pass_count = pass_count + 1;

            end
            else begin

                $display("FAIL: %0s | Expected=%d Got=%d",
                         test_name, expected_result, result);

                fail_count = fail_count + 1;

            end
        end
    endtask

    initial begin

        $dumpfile("alu.vcd");
        $dumpvars(0, alu_tb);

        // ADDITION
        A = 20; B = 10; opcode = 3'b000;
        check_result(30, 0, 0, "ADD");

        // SUBTRACTION
        A = 20; B = 10; opcode = 3'b001;
        check_result(10, 0, 0, "SUB");

        // AND
        A = 20; B = 10; opcode = 3'b010;
        check_result(0, 1, 0, "AND");

        // OR
        A = 20; B = 10; opcode = 3'b011;
        check_result(30, 0, 0, "OR");

        // XOR
        A = 20; B = 10; opcode = 3'b100;
        check_result(30, 0, 0, "XOR");

        // NOT
        A = 20; B = 10; opcode = 3'b101;
        check_result(235, 0, 0, "NOT");

        // LEFT SHIFT
        A = 20; B = 10; opcode = 3'b110;
        check_result(40, 0, 0, "LEFT SHIFT");

        // RIGHT SHIFT
        A = 20; B = 10; opcode = 3'b111;
        check_result(10, 0, 0, "RIGHT SHIFT");

        // BOUNDARY TESTS

        // Addition overflow
        A = 200; B = 100; opcode = 3'b000;
        check_result(44, 0, 1, "ADD OVERFLOW");

        // Maximum addition
        A = 255; B = 1; opcode = 3'b000;
        check_result(0, 1, 1, "MAX ADDITION");

        // Zero result
        A = 20; B = 20; opcode = 3'b001;
        check_result(0, 1, 0, "ZERO RESULT");

        // Normal addition
        A = 50; B = 25; opcode = 3'b000;
        check_result(75, 0, 0, "NORMAL ADDITION");

        $display("--------------------------------");
        $display("TOTAL TESTS: %0d", pass_count + fail_count);
        $display("PASSED: %0d", pass_count);
        $display("FAILED: %0d", fail_count);
        $display("--------------------------------");

        $finish;

    end

endmodule