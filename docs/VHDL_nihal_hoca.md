# BIMU4044 – VLSI Design

# Final Project

In this final project, you are asked to design, implement, and simulate a complete 8-bit Central Processing Unit (CPU) using VHDL as the hardware description language and Xilinx Vivado as the simulation and synthesis tool. This project builds upon the ALU design you completed in the midterm, now extending it into a fully functional stored-program processor.

The CPU must follow a von Neumann architecture and execute a custom instruction set. It must include all essential hardware components: an ALU, a register file, a program counter, an instruction register, a control unit, and a memory interface. All inputs and outputs will be stored in registers and all operations must be observable through clock cycles.

The design must be described at the RTL (Register Transfer Level) in VHDL. Functional simulation must be performed in Xilinx Vivado with a testbench covering all instructions and corner cases.

## 1. CPU Architecture:

The CPU consists of the following hardware blocks, each of which must be implemented as a separate VHDL entity:

| Component | Description |
|---|---|
| **Program Counter (PC)** | 4-bit register holding the address of the next instruction to be fetched. Increments by 1 each clock cycle unless a branch/jump instruction modifies it. |
| **Instruction Memory** | Stores program instructions N x 4-bit word addressable by the PC. N is the number of instructions that can be stored. Minimum N value should be 16. |
| **Instruction Register (IR)** | Holds minimum 12-bit instruction fetched from memory during the Fetch stage. |
| **Control Unit (CU)** | Finite State Machine (FSM) that decodes the opcode field of the IR and generates all control signals for the datapath (register write-enable, ALU function select, memory enable, etc.). |
| **Register File** | Minimum 2 general-purpose 4-bit registers (R0–R1). If you want to add more registers you need to design IR accordingly. |
| **ALU** | Performs all arithmetic and logic operations listed in Section 2. Takes two 4-bit operands and a 4-bit function select code; produces an 4-bit result and status flags (Z, C, V, S). |
| **Data Memory** | Read/write RAM, minimum 16 x 4-bit, for LOAD and STORE instructions. |
| **Status Register** | Stores the four ALU flags: Zero (Z), Carry (C), Overflow (V), Sign (S). Updated after every ALU operation. |

**The datapath must implement a classic three-stage pipeline:**

**Fetch → Decode → Execute**

*Pipeline hazards are not required to be handled; you may insert a NOP instruction between data-dependent instructions in your test programs.*

## 2. Instruction Set Architecture (ISA)

Your CPU must support **at least 8 instructions** from the list below.

| # | Opcode | Mnemonic | Operation | Description |
|---|---|---|---|---|
| 1 | **0000** | ADD RD, RS | RD ← RD + RS | 4-bit unsigned addition. Sets Z, C, V, S flags. |
| 2 | **0001** | SUB RD, RS | RD ← RD − RS | Subtraction via two’s complement. Sets Z, C, V, S flags. |
| 3 | **0010** | AND RD, RS | RD ← RD ∧ RS | Bitwise AND on all 4 bits. Sets Z, S flags. |
| 4 | **0011** | OR RD, RS | RD ← RD ∨ RS | Bitwise OR on all bits. Sets Z, S flags. |
| 5 | **0100** | XOR RD, RS | RD ← RD ⊕ RS | Bitwise XOR on all bits. Sets Z, S flags. |
| 6 | **0101** | NOT RD | RD ← ¬RD | Bitwise complement of RD. Sets Z, S flags. |
| 7 | **0110** | INC RD | RD ← RD + 1 | Increment RD. Sets Z, C, V, S flags. |
| 8 | **0111** | DEC RD | RD ← RD − 1 | Decrement RD. Sets Z, C, V, S flags. |
| 9 | **1000** | SHL RD | RD ← RD « 1 | Logical shift left by 1; fill LSB with 0. Carry = shifted-out MSB. |
| 10 | **1001** | SHR RD | RD ← RD » 1 | Logical shift right by 1; fill MSB with 0. Carry = shifted-out LSB. |
| 11 | **1010** | ADDI RD, IMM | RD ← RD + IMM | Add 4-bit register and 4-bit immediate. Sets Z, C, V, S flags. |
| 12 | **1011** | MOVI RD, IMM | RD ← IMM | Load 4-bit immediate value into RD. |
| 13 | **1100** | LOAD RD, ADDR | RD ← Mem[ADDR] | Load 4-bit value from data memory at address ADDR. |
| 14 | **1101** | STORE RD, ADDR | Mem[ADDR] ← RD | Store 4-bit register value to data memory at address ADDR. |
| 15 | **1110** | JZ ADDR | PC ← ADDR if Z = 1 | Jump if Zero Flag = 1 |
| 16 | **1111** | JMP ADDR | PC ← ADDR | Unconditional jump to address ADDR. |

You may extend the instruction set with additional instructions.

## 3. Instruction Format

You are free to define your own instruction format. However:

- The instruction width must be clearly defined.
- Opcode bits must be documented.
- Register and address fields must be explained in the report.

An example format is shown below:

| Bits | Purpose |
|---|---|
| **[11:8]** | Opcode |
| **[7:6]** | Destination Register |
| **[5:4]** | Source Register |
| **[3:0]** | Immediate/Address |

## 4. Status Flags

The Status Register holds four 1-bit flags. Flags are updated after every ALU instruction:

| Flag | Name | Condition |
|---|---|---|
| **Z** | **Zero** | Set to 1 if the result of the operation is 0x00; cleared otherwise. Applicable to all ALU instructions. |
| **C** | **Carry** | Set to the carry-out of bit 3 for ADD/INC/ADDI. Set to the borrow for DEC/SUB. Set to the shifted-out bit for SHL/SHR. Cleared for all other operations. |
| **V** | **Overflow** | Set to 1 if signed overflow occurs in ADD, INC, DEC, ADDI, or SUB. Computed as: V = Carry_out XOR Carry_into_bit7. Cleared for all other operations. |
| **S** | **Sign** | Set to the most significant bit (bit 3) of the result for all ALU operations. |

## 5. Simulation Requirements

Functional simulation must be performed entirely in Xilinx Vivado (Behavioral Simulation).

- The testbench must execute at least one instance of implemented instructions listed in Section 2.
- Waveform screenshots must be included in the report, annotated to indicate which instruction each region corresponds to.

You are expected to prepare a meaningful sample program that executes correctly on your CPU.

Example program behaviors:

- Summation
- Counter
- Maximum number finder
- Basic calculator
- Memory copy operation

*The assembly source of your test program (as comments in VHDL) must be included in the report.*

## 6. Design Requirements

Each component listed in Section 1 must be implemented as a separate, standalone VHDL entity with a clearly defined port map. The CPU top-level entity must instantiate and interconnect all components.

The following constraints apply to the VHDL implementation:

- You may use IEEE standard libraries (std_logic, numeric_std). Third-party IP cores are not permitted.
- All registers (PC, IR, Register File, Status Register) must be clocked on the rising edge of the clock signal.
- The ALU must be purely combinational (no clock sensitivity).
- The Control Unit must be implemented as an explicit FSM with clearly named states: FETCH, DECODE, EXECUTE (and WRITEBACK if applicable).
- Instruction Memory must be initialized from a constant array defined in a VHDL package or generic.
- All entity and signal names must be descriptive and consistent with the naming conventions in this document.
- A top-level testbench entity (cpu_tb) must instantiate the complete CPU and apply at least 30 clock cycles of stimuli.

## 7. Project Submission:

- The project may be completed in groups of 2–3 students.
  - Individual submissions are not accepted.
  - You are supposed to fill in the Google Form below to submit your group members.
    - https://forms.gle/qvSQHffEUQCTpXVS6
  - If you do not submit the form by **June 2, 23:59**, *you will be assigned to a group randomly.*
- Submission deadline: **June 16, 23:59**
  - <span style="color:red">**Groups that do not upload their reports will not be allowed to present their projects and will be considered as absent for final exam.**</span>
- For submission, you must upload a ZIP file through CANVAS, which includes:
  - The complete Xilinx Vivado project folder (including all VHDL source files and testbench).
- A detailed project report including:
  - Block diagram of the full CPU datapath and control unit FSM state diagram.
  - VHDL entity-port tables for all components.
  - Assembly listing of your test program with comments.
  - Annotated waveform screenshots from Vivado simulation.
  - Division of work between group members.
  - Difficulties encountered and how they were resolved.
- Only one submission per group is required.
- The name of the uploaded ZIP file must be in form of student1ID_student2ID_student3ID.zip

## 8. Project Presentation:

- You are expected to present your project and report on June 17, 2026, 09:25.
  - You will run a simulation during presentation.
  - Power point presentation is optional.
  - Your presentation should not exceed 20 minutes including demo of the project.
- Every group member is expected to speak and demonstrate understanding of the design.
  - <span style="color:red">**Students who do not make a presentation will be considered as absent for final exam.**</span>