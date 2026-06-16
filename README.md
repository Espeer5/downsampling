# SDR Digital Downsampler

This repository contains a small, readable VHDL digital downsampler. The design
prioritizes clear hierarchy, named internal signals, and deterministic
simulation behavior over aggressive DSP optimization.

## Contents

```text
rtl/
  sdr_types_pkg.vhd        Shared constants and VHDL subtypes
  sdr_downsampler_top.vhd  Top-level integration
  nco.vhd                  Numerically controlled oscillator
  mixer.vhd                Real-input I/Q mixer
  low_pass_fir.vhd         16-tap low-pass FIR
  decimator.vhd            Keep-one-in-four decimator

sim/
  tb_sdr_downsampler.vhd   Deterministic testbench

docs/
  architecture.md          Block-level design explanation
  block_diagrams.md        Mermaid and ASCII block diagrams
  build_and_sim.md         Local compile and simulation instructions
  interfaces.md            Top-level and block interface reference
  implementation_notes.md  Design choices, limitations, and extension points
  reports/
    design_report.md       Design summary and traceability
    verification_report.md Validation approach and latest known result

manifest/
  design_manifest.json     Machine-readable blocks, ports, signals, docs, and verification links

generated/
  ghdl/
    sdr_downsampler_top_synth.vhd  GHDL synthesized VHDL netlist artifact
    sdr_downsampler_hierarchy.json Machine-readable generated hierarchy summary

sim/golden/
  tb_sdr_downsampler_golden.csv    Expected output samples asserted by the testbench
  verified_paths.json              Verified and unverified path metadata
```

## Quick Start

Install GHDL, then run:

```sh
make sim
```

The simulation compiles the RTL, elaborates `tb_sdr_downsampler`, runs the
testbench, and writes `sim/tb_sdr_downsampler.ghw`.

Useful targets:

```sh
make compile
make sim
make wave
make artifacts
make clean
```

## Top-Level Behavior

The downsampler accepts a real signed ADC sample stream and a phase increment.
The NCO generates sine and cosine samples, the mixer splits the real input into
I and Q baseband paths, each path is filtered by an FIR, and each filtered path
is decimated by `DECIM_FACTOR`.

Default package parameters:

| Name | Value | Meaning |
| --- | ---: | --- |
| `SAMPLE_WIDTH` | 16 | ADC, NCO, FIR output, and final output width |
| `PHASE_WIDTH` | 24 | NCO phase accumulator width |
| `LUT_BITS` | 8 | NCO lookup address width |
| `MIXER_WIDTH` | 32 | Mixer product width |
| `FIR_TAPS` | 16 | FIR length per I/Q path |
| `DECIM_FACTOR` | 4 | Output one sample per four filtered samples |

## Documentation Entry Points

- Start with [Architecture](docs/architecture.md) for the block-by-block
  explanation.
- See [Block Diagrams](docs/block_diagrams.md) for renderable diagrams.
- See [Build and Simulation](docs/build_and_sim.md) for exact commands.
- See [Design Report](docs/reports/design_report.md) for requirement
  traceability.
- See [Verification Report](docs/reports/verification_report.md) for the
  current validation status.
- See [Machine-Readable Manifest](manifest/design_manifest.json) for block,
  port, signal, artifact, and verification metadata.
