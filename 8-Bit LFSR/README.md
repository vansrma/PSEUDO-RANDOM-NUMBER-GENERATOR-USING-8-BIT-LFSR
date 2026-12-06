
# 8-Bit LFSR-Based Pseudo-Random Sequence Generator

## Overview

Designed and simulated an 8-bit Linear Feedback Shift Register (LFSR) using Verilog HDL.

An LFSR is a sequential digital circuit that generates a sequence of binary patterns using shift-register operations and feedback logic.

This project implements an 8-bit LFSR with XNOR-based feedback and a testbench that detects repeated states.

## Architecture

- 8-bit shift register
- Clock-driven sequential operation
- Synchronous active-HIGH reset
- XNOR feedback logic
- Parallel 8-bit output

## Feedback Equation

FB = ~(Q[7] ^ Q[5] ^ Q[4] ^ Q[3])

The feedback bit is inserted into the least significant bit during each clock cycle.

## Verilog Implementation

### Design Features
- 8-bit register: `s[7:0]`
- Positive-edge-triggered operation
- Synchronous reset
- Concatenation-based shifting
- Continuous assignment for output

### Shift Operation

`s <= {s[6:0], fb};`

The register shifts left by one position, and the feedback bit enters bit 0.

## Testbench Features

- Clock generation with a 20 ns period.
- Reset initialization.
- VCD waveform generation.
- Output monitoring.
- State tracking using a 256-bit array.
- Repeated-state detection.

The testbench checks up to 256 clock cycles and terminates when a previously visited state is detected.

## Simulation and Verification

The testbench monitors:
- Current simulation time
- 8-bit LFSR output
- Iteration count
- Repeated-state occurrence

## Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave

## Applications

- Pseudo-random pattern generation
- Built-in self-test (BIST)
- Digital communication systems
- Scrambling and descrambling
- CRC-related hardware concepts
- Hardware testing

## Learning Outcomes

- Understood LFSR architecture and operation.
- Implemented sequential logic using Verilog HDL.
- Learned XOR/XNOR feedback logic.
- Practiced shift-register implementation.
- Understood state tracking and repeated-state detection.
- Explored pseudo-random sequence generation.

## Future Improvements

- Calculate the exact sequence period.
- Implement a nonzero configurable seed.
- Compare XOR and XNOR feedback implementations.
- Verify maximal-length sequence behavior.
- Explore FPGA implementation.

---
**Project Type:** Independent RTL Design Project  
**Domain:** Digital Design | VLSI | Verilog HDL
