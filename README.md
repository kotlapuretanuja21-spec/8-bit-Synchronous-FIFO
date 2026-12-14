
# 8-bit Synchronous FIFO Design and Verification

## Project Overview
This project implements an 8-bit Synchronous FIFO (First In, First Out) using Verilog HDL.

The FIFO stores 8 data entries and follows the First In, First Out principle.

## Features
- 8-bit data width
- 8 memory locations
- Synchronous reset
- Read and Write operations
- Full and Empty status flags
- Verilog testbench
- Simulation waveform

## FIFO Operations

| Control | Function |
|---|---|
| wr_en | Write enable |
| rd_en | Read enable |
| full | FIFO is full |
| empty | FIFO is empty |
| rst | Synchronous reset |

## Project Structure

```text
8-bit-Synchronous-FIFO/
├── rtl/
│   └── fifo.v
├── testbench/
│   └── fifo_tb.v
├── waveform/
│   └── fifo_waveform.png
└── README.md
```

## Verification Results

The testbench checks:
- Reset operation
- FIFO read and write
- Data ordering (FIFO behavior)
- Empty flag
- Full flag

### Simulation Summary

- Total PASS: 14
- Total FAIL: 0

## Simulation Waveform

![FIFO Simulation Waveform](waveform/fifo_waveform.png)

## Tools Used
- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave

## Author
Tanuja Kotlapure
