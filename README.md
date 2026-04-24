# MERGEN-VHDL-Verilog Examples

Demonstration HDL repository for the Mergen Digital Processor SoC concept. This lab combines small VHDL and Verilog modules into an educational view of how a processor core, register file, cache, and memory system can be described and tested.

![Mergen Digital Processor SoC Architecture](assets/mergen-soc-architecture.png)

## Demonstration Goal

The architecture image shows the intended processor-level organization: a pipelined core communicates through a system data bus, uses L1/L2 cache blocks, and reaches memory through a memory interface. The source files in this repository are compact HDL examples that model the building blocks behind that diagram.

This is not a finished commercial CPU implementation. It is a clean learning workspace for experimenting with reusable digital design components in both VHDL and Verilog.

## Architecture Walkthrough

### Processor Core

The core area in the diagram represents the instruction pipeline: fetch, decode, execute, memory, and write-back. In this repository, the register file example is the first core-facing component.

- `register.vhd` implements a parameterized register file.
- `registertb.vhd` verifies reset, write, read, and zero-register behavior.
- Register `x0` is protected so it remains zero, matching a common CPU design convention.

### Memory Subsystem

The top-level memory and memory-interface blocks are represented by small RAM examples.

- `memory.vhd` models split instruction/data behavior using the high address bit.
- `memory.v` provides a simple parameterized single-port RAM in Verilog.
- Address width, data width, and depth are configurable for experiments.

### Cache Layer

The cache path in the diagram is represented by a direct-mapped cache model.

- `cache.vhd` stores cache data, tags, and valid bits.
- `hit` reports whether a read address matches a valid cached line.
- The cache is intentionally small and readable so it can be extended into larger L1/L2 experiments.

### Verilog Examples

The `verilog_projects` folder contains starter modules for quick simulation and syntax practice.

- `verilog_projects/xor.v` includes an XOR gate and testbench.
- `verilog_projects/deneme.v` is a minimal hello-style Verilog simulation example.

## Repository Structure

```text
.
|-- assets
|   `-- mergen-soc-architecture.png
|-- cache.vhd
|-- memory.v
|-- memory.vhd
|-- register.vhd
|-- registertb.vhd
`-- verilog_projects
    |-- deneme.v
    `-- xor.v
```

## Quick Simulation

### VHDL Register File

```bash
ghdl -a --std=08 register.vhd registertb.vhd
ghdl -e --std=08 registertb
ghdl -r --std=08 registertb --stop-time=200ns
```

### Verilog XOR Testbench

```bash
iverilog -o xor_tb verilog_projects/xor.v
vvp xor_tb
```

## Suggested Expansion Path

1. Connect `RegisterFile` to a small ALU and instruction decoder.
2. Use `Cache` as an L1 cache experiment between the core and memory.
3. Expand `Memory` into a bus-facing memory interface.
4. Add testbenches for cache hit/miss cases and memory read/write timing.
5. Combine the blocks into a top-level Mergen SoC demonstration module.

## Project Notes

- HDL files are intentionally small, readable, and suitable for lab work.
- Generics and parameters can be changed to test different bus and memory sizes.
- VHDL examples use VHDL-2008 style constructs, so strict simulators should be run with VHDL-2008 enabled.

## Author

Burak Erdem
