# MIPS Control Unit and ALU

The control unit, ALU and ALU control of a 5-stage pipelined MIPS processor, written in Verilog.

## My work
`my_impl.v` contains three modules:

| Module | Role |
|---|---|
| `control_unit` | Decodes the instruction into EX, MEM and WB pipeline control signals, the shift amount and a `bne` flag |
| `alu_control` | Selects the ALU operation from `ALUop` and the function field |
| `alu_unit` | Performs the operation and sets the zero flag |

The rest of the pipeline (stages, register file and memories) was provided by the course.

## Supported instructions
| Type | Instructions |
|---|---|
| R-type | `add`, `sub`, `and`, `or`, `slt` |
| Immediate | `addi`, `andi`, `ori` |
| Load / store | `lw`, `sw` |
| Branch | `beq`, `bne` |

## Usage
`my_impl.v` is not a standalone design: it connects to the surrounding pipeline modules.

## Background
Technion logic design course project.
