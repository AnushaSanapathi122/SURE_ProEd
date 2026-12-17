# Sequence Detector Using Mealy FSM

## Problem Statement

Design a sequence detector that detects the Date of Birth (DoB), encoded as a binary sequence, in a random input bitstream.

## Target Sequence

**Birthday: June 12**

- Month (6) = `0110` (4 bits)
- Day (12) = `01100` (5 bits)
- Target Sequence = `011001100` (9 bits)

## Design Approach

- Implemented using a Mealy Finite State Machine (FSM).
- Each state represents the matched input bits.
- State transitions depend on the incoming serial input.
- Output is asserted when the target sequence is detected.
- Random input bits are generated using `$random` in the testbench.

## State Transition Table

| Current State | Meaning (Bits Seen) | Next State if `in = 0` | Next State if `in = 1` |
|---|---|---|---|
| s0 | Idle / No match | s1 | s0 |
| s1 | `0` | s1 | s2 |
| s2 | `01` | s1 | s3 |
| s3 | `011` | s4 | s0 |
| s4 | `0110` | s1 | s5 |
| s5 | `01101` | s1 | s6 |
| s6 | `011011` | s7 | s0 |
| s7 | `0110110` | s1 | s5 |

## Simulation Waveform

**Simulation Tool: Xilinx Vivado**

<img width="1588" height="723" alt="Screenshot 2026-12-18 003402" src="https://github.com/user-attachments/assets/210de75d-2c0b-4b26-a74c-7ad8cf088115" />


## Tools Used

- Verilog HDL
- Xilinx Vivado

- `seq_d.v` – FSM design
- `tb_seq_d.v` – Testbench
