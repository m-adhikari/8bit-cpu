# 8-bit CPU in Verilog

I built a small CPU from scratch to see how an instruction goes from a word in ROM to a value in a register. It has an 8-bit datapath, a 16-bit instruction word, and a small ISA. I encoded the demo program by hand.

## Run it

With Icarus Verilog installed, run these from the project root:

```bash
bash compile.sh       # Run the ROM demo and write cpu.vcd
bash run-tests.sh     # Run all 15 self-checking testbenches
```

The ROM demo should print `PC=4 R3=17 Z=1` and `PASS`. Open the trace with `gtkwave cpu.vcd`.

## What's in this folder

- `rtl/` has the CPU and its hardware modules.
- `tests/` has the module testbenches and the top-level ROM smoke test.
- `docs/` has the fetch and datapath diagrams and the annotated waveform.

## Architecture

| Component | Current design |
|---|---|
| Program counter | 8-bit, word-addressed, synchronous reset, increments by one per clock |
| Instruction ROM | 16-bit combinational read, four hardcoded words, default NOP |
| Register file | Eight 8-bit registers, two combinational read ports, one synchronous write port |
| ALU | ADD, SUB, AND, OR, XOR. Arithmetic uses an 8-bit ripple-carry adder. |
| Status register | Synchronously captures the ALU flags when `flags_we` is high |
| Execution | The decoder, control logic, and datapath settle between rising edges. The PC and any enabled destination registers update on the same edge. |

![Fetch and control schematic](docs/cpu-fetch-control.svg)

`cpu_top` connects the program counter and ROM to `cpu_core`. The PC has its own incrementer so the ALU is free to work on the current instruction during the same cycle. Inside the core, the decoder extracts fields and the control unit decides which datapath operations and writes to enable.

![Execution datapath schematic](docs/cpu-datapath.svg)

The register file receives the three decoded register addresses. The ALU always reads source A from the register file. `alu_src` selects source B or the immediate. `wb_sel` is a separate mux that lets `MOVI` write the immediate directly. `CMP` enables the status register and leaves general-purpose register write-back disabled. Both storage blocks use the same clock and synchronous reset.

## Instruction set

| Opcode | Binary | Mnemonic | Effect |
|---|---|---|---|
| `0x00` | `00000` | NOP | No register or flag write |
| `0x01` | `00001` | ADD | `Rd = Ra + Rb` |
| `0x02` | `00010` | SUB | `Rd = Ra - Rb` |
| `0x03` | `00011` | AND | `Rd = Ra & Rb` |
| `0x04` | `00100` | OR | `Rd = Ra \| Rb` |
| `0x05` | `00101` | XOR | `Rd = Ra ^ Rb` |
| `0x0B` | `01011` | MOVI | `Rd = imm8`, flags held |
| `0x0C` | `01100` | ADDI | `Rd = Rd + imm8` |
| `0x0D` | `01101` | SUBI | `Rd = Rd - imm8` |
| `0x0E` | `01110` | CMP | Update flags from `Ra - Rb` |

Register arithmetic, logic, and immediate arithmetic update the flags. Arithmetic results keep the low eight bits. The current decoder allows writes to all eight registers, including R0.

| Format | `[15:11]` | `[10:8]` | `[7:0]` |
|---|---|---|---|
| Register | Opcode | Destination, ignored by CMP | `Ra[7:5]`, `Rb[4:2]`, reserved `[1:0]` |
| Immediate | Opcode | Destination, also source A for ADDI and SUBI | `imm8` |

For example, `00001_011_001_010_00` decodes to `ADD R3, R1, R2`. The register format leaves two low bits reserved for future use. Encode them as zero for v1. The present decoder ignores them on register instructions, while immediate instructions use those bits as part of `imm8`. Unassigned opcodes currently fall through to NOP behavior.

| Flag | Bit | Meaning in the current RTL |
|---|---|---|
| C | 0 | Adder carry-out. For subtraction, 1 means no unsigned borrow. For logic instructions, this bit still comes from the arithmetic block. |
| N | 1 | Result bit 7 |
| Z | 2 | Result equals zero |
| V | 3 | Signed overflow for ADD/SUB, zero for logic operations |

## Waveform walkthrough

![Annotated GTKWave trace of ROM fetch, ADD write-back, and CMP flag update](docs/cpu-fetch-demo.svg)

| PC before edge | ROM word | Instruction | Rising edge | Effect |
|---|---|---|---|---|
| 0 | `0x590A` | MOVI R1, #10 | 15 ns | R1 becomes 10 |
| 1 | `0x5A07` | MOVI R2, #7 | 25 ns | R2 becomes 7 |
| 2 | `0x0B28` | ADD R3, R1, R2 | 35 ns | R3 becomes 17 |
| 3 | `0x706C` | CMP R3, R3 | 45 ns | Stored flags become `0x05` |

Before 35 ns, `write_data` is already `0x11`, the destination is R3, and `reg_we` is high. The edge stores the value and advances the PC to 3. CMP then computes zero combinationally, so live `alu_flags` becomes `0x05`. At 45 ns, `flags_we` captures that value while `reg_we` is low. The two set bits are Z and C. The testbench checks the stored R3 value directly after execution.

## Where the project stands

The fixed-program fetch loop is working in simulation. The top-level smoke test verifies the four-instruction ROM program end to end. Run all 15 self-checking testbenches with `bash run-tests.sh`. The diagrams follow the current RTL. I plan to add my hand-drawn schematic as a separate PDF.

- **Verification.** Expand end-to-end ROM programs to cover immediate arithmetic and more flag cases. The module-level suite already covers reset, write enables, decoder fields, and carry versus signed overflow.
- **Barrel shifter.** Add a combinational 8-bit shift path. For a variable count, mux stages can select shifts of 1, 2, and 4 positions. One ISA option is dedicated shift opcodes using the low three bits of `imm8` as the count. The two reserved register-format bits could encode a mode, but by themselves they can represent only four values. The shift encoding and flag behavior are open design decisions.
- **Branching.** Give the PC a next-address mux and use the stored flags for conditional branches. This would let the ROM program implement a loop. Choose branch target encoding and verify both taken and untaken paths.
- **FPGA implementation.** Synthesize against a board target, report utilization and timing, and use a clock enable or observable outputs to demonstrate execution on hardware.

## Design choices

- **Separate PC incrementer.** The PC computes its next address while the ALU executes the current instruction. Both results are ready for the same rising edge.
- **Two muxes for immediates.** ADDI sends the immediate to the ALU as operand B. MOVI sends it directly to the register file through the write-back mux.
- **Carry and signed overflow.** The carry bit indicates an unsigned carry on addition or no borrow on subtraction. The overflow bit reports when the signed arithmetic result falls outside the 8-bit signed range. Comparing equal values yields zero with no borrow, so CMP stores `0x05`.
- **Branching through the PC.** A next-address mux would let a branch choose between PC + 1 and a target using the stored flags. A test should cover both taken and untaken branches and check the next ROM address.
- **Clock frequency.** One candidate timing path runs from the PC through the ROM, decode, register reads, ripple-carry adder, and write-back mux. An FPGA timing report would identify the actual critical path.
