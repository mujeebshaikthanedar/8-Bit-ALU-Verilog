# 8-Bit-ALU-Verilog
8-bit Arithmetic Logic Unit designed and verified using Verilog HDL.
# 8-Bit Arithmetic Logic Unit (ALU)

## Project Overview
Designed an 8-bit Arithmetic Logic Unit (ALU) using Verilog HDL. The ALU performs arithmetic and logical operations based on a 3-bit opcode.

The design was simulated using Icarus Verilog and verified through a self-checking testbench.

## Features
- 8-bit input and output.
- 3-bit opcode selection.
- Arithmetic and logical operations.
- Carry flag generation.
- Zero flag detection.
- Automated testbench verification.

## Supported Operations

| Opcode | Operation |
|:---:|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | Bitwise AND |
| 011 | Bitwise OR |
| 100 | Bitwise XOR |
| 101 | Bitwise NOT |
| 110 | Left Shift |
| 111 | Right Shift |

## Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code

## Project Structure

```text
ALU_PROJECT/
├── alu.v
├── alu_tb.v
├── alu.vcd
└── README.md
```

## Simulation

Compile:

```bash
iverilog -g2012 -o alu_sim alu.v alu_tb.v
```

Run:

```bash
vvp alu_sim
```

## Verification

The self-checking testbench verifies all eight operations and additional boundary conditions, including arithmetic overflow and zero-result detection.

## Learning Outcomes
- RTL design fundamentals.
- Combinational logic implementation.
- Verilog testbench development.
- Functional verification.
- Digital arithmetic operations.
  #Author
  Shaik Thanedar Mujeeb
