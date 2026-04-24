# Verilog and VHDL Mini Projects

Cleaned and test-friendly HDL examples built with both VHDL and Verilog.

## Highlights

- Fixed broken/incomplete source files
- Added consistent memory and register modules
- Added a valid VHDL testbench for the register file
- Added a clean XOR gate example and testbench in Verilog
- Added a minimal direct-mapped cache model in VHDL

## Project Structure

```text
.
|-- cache.vhd
|-- memory.v
|-- memory.vhd
|-- register.vhd
|-- registertb.vhd
`-- verilog_projects
    |-- deneme.v
    `-- xor.v
```

## Modules

### VHDL

- `cache.vhd`: Simple direct-mapped cache model with `hit` output
- `memory.vhd`: Parameterized split memory (instruction/data behavior)
- `register.vhd`: 32-bit style register file (`x0` stays zero)
- `registertb.vhd`: Testbench with assertions for write/read behavior

### Verilog

- `memory.v`: Parameterized single-port RAM
- `verilog_projects/deneme.v`: Basic hello-style simulation example
- `verilog_projects/xor.v`: XOR gate and testbench

## Quick Start

### Run VHDL testbench with GHDL

```bash
ghdl -a register.vhd registertb.vhd
ghdl -e registertb
ghdl -r registertb --stop-time=200ns
```

### Run Verilog XOR testbench with Icarus Verilog

```bash
iverilog -o xor_tb verilog_projects/xor.v
vvp xor_tb
```

## Notes

- Files are intentionally small and educational.
- Generic/parameter values can be tuned for experiments.
- If your simulator is strict, use VHDL-2008 mode for `process(all)`.

## Author

Burak Erdem
