# Streaming Histogram Counter

Each accepted sample increments exactly one of sixteen counters. Each counter saturates independently at 255. The read port is combinational.

[Open the interactive demo](https://thinh-2149.github.io/streaming-histogram/) · [GitHub Actions](https://github.com/Thinh-2149/streaming-histogram/actions/workflows/verify.yml)

## Circuit

```mermaid
flowchart LR
    A["Valid 4-bit sample"] --> B["Bin decoder"] --> C["Saturating count bank"] --> D["Read multiplexer"]
```

## Signal interface

| Signal | Direction | Width (bits) | Meaning |
| --- | --- | --- | --- |
| `clk` | in | 1 | Rising-edge clock. |
| `reset` | in | 1 | Active-high synchronous reset. |
| `sample_valid` | in | 1 | Accept sample on the next clock. |
| `sample` | in | 4 | Intensity used as the write index. |
| `read_bin` | in | 4 | Bin selected for observation. |
| `count` | out | 8 | Current count of the selected bin. |

Clock and reset are synchronous to the rising edge. Apply reset for at least one rising edge before driving a transaction.

## Experiments and checks

- **Separated repeats.** Feed the first three strip values. Bin 2 = 2. Bin 5 = 1.
- **Valid goes low.** Insert an idle clock after a sample. Two clock edges, one accepted sample.
- **Saturating count.** Feed 256 copies of level 15. Bin F held at 255 on the final edge.

The interactive controls run a JavaScript model. Open **Recorded RTL samples** to inspect captured simulator output for the deployed commit. Feed 2, 5, 2, then insert one idle clock. Read bin 2 after each edge.

## Reproduce

Install Icarus Verilog, Yosys, Node.js and Bash. From the repository root run

```sh
bash verify.sh
python3 -m http.server 8000 --directory dist
```

Open `http://localhost:8000/` to explore the locally built page. The self-checking SystemVerilog testbench stops on an incorrect result. Yosys synthesizes the top module and runs `check -assert` on its netlist. The `rtl-verification` artifact includes the VCD waveform, CSV and JSON samples, simulation and synthesis logs, and the synthesized JSON netlist. The final Actions job opens the deployed revision at 390 px, runs all three browser scenarios and validates the source link and recorded samples.
