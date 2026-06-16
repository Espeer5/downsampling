# Design Report

## Summary

This repository implements a complete hierarchical VHDL SDR digital
downsampler. The design contains an NCO, mixer, parallel I/Q FIR filters, and
parallel I/Q decimators.

Primary objective: provide a readable and visualization-friendly RTL structure.

## Source Files

| File | Purpose |
| --- | --- |
| `rtl/sdr_types_pkg.vhd` | Shared type and constant definitions |
| `rtl/nco.vhd` | Phase accumulator and sine/cosine generation |
| `rtl/mixer.vhd` | Real input to I/Q mixer |
| `rtl/low_pass_fir.vhd` | Fixed-coefficient low-pass FIR |
| `rtl/decimator.vhd` | Keep-one-in-four decimator |
| `rtl/sdr_downsampler_top.vhd` | Top-level structural integration |
| `sim/tb_sdr_downsampler.vhd` | Deterministic simulation testbench |
| `manifest/design_manifest.json` | Machine-readable design manifest |
| `generated/ghdl/sdr_downsampler_top_synth.vhd` | GHDL synthesized VHDL netlist artifact |
| `generated/ghdl/sdr_downsampler_hierarchy.json` | Machine-readable hierarchy summary |
| `sim/golden/tb_sdr_downsampler_golden.csv` | Golden I/Q output samples |
| `sim/golden/verified_paths.json` | Verified and unverified path metadata |

## Requirement Traceability

| Requirement | Implementation |
| --- | --- |
| Complete synthesizable VHDL downsampler | RTL files under `rtl/` |
| Clear hierarchy top -> NCO -> mixer -> FIR -> decimator | `sdr_downsampler_top.vhd` instances `u_nco`, `u_mixer`, `u_fir_i`, `u_fir_q`, `u_decimator_i`, `u_decimator_q` |
| Simple testbench | `sim/tb_sdr_downsampler.vhd` |
| Named internal signals for graph extraction | Top-level signals such as `nco_sin_sample`, `mixer_i_sample`, `fir_i_sample`, `decim_i_sample` |
| Deterministic output behavior | Fixed reset, fixed phase increment, fixed repeating ADC stimulus |
| Richer golden-output verification | `tb_sdr_downsampler` asserts all samples in `sim/golden/tb_sdr_downsampler_golden.csv` |
| Machine-readable manifest | `manifest/design_manifest.json` |
| Generated hierarchy/netlist artifact | `generated/ghdl/sdr_downsampler_top_synth.vhd` and `generated/ghdl/sdr_downsampler_hierarchy.json` |
| Clarity over DSP optimization | One direct RTL entity per block and unpipelined FIR for readability |

## Package Parameters

| Name | Value |
| --- | ---: |
| `SAMPLE_WIDTH` | 16 |
| `PHASE_WIDTH` | 24 |
| `LUT_BITS` | 8 |
| `MIXER_WIDTH` | 32 |
| `FIR_TAPS` | 16 |
| `DECIM_FACTOR` | 4 |

## Structural Hierarchy

```text
sdr_downsampler_top
  u_nco : nco
  u_mixer : mixer
  u_fir_i : low_pass_fir
  u_fir_q : low_pass_fir
  u_decimator_i : decimator
  u_decimator_q : decimator
```

## Main Internal Signals

| Signal | Type | Description |
| --- | --- | --- |
| `nco_sin_sample` | `sample_t` | NCO sine output |
| `nco_cos_sample` | `sample_t` | NCO cosine output |
| `mixer_i_sample` | `mixed_t` | I mixer product |
| `mixer_q_sample` | `mixed_t` | Q mixer product |
| `fir_i_valid` | `std_logic` | I FIR output valid |
| `fir_q_valid` | `std_logic` | Q FIR output valid |
| `fir_i_sample` | `sample_t` | I FIR output |
| `fir_q_sample` | `sample_t` | Q FIR output |
| `decim_i_valid` | `std_logic` | I decimator output valid |
| `decim_q_valid` | `std_logic` | Q decimator output valid |
| `decim_i_sample` | `sample_t` | I decimator output |
| `decim_q_sample` | `sample_t` | Q decimator output |
| `combined_out_valid` | `std_logic` | Top-level output valid |

## Synthesis Notes

The RTL uses `ieee.numeric_std` signed and unsigned arithmetic. The design is
intended to be synthesizable, but it has not been optimized for FPGA resource
usage or maximum clock frequency.

The FIR is written as a single-cycle multiply-accumulate loop for clarity. A
production implementation might pipeline the tap multipliers or use dedicated
DSP resources more explicitly.

## Review Notes

The current version is appropriate for:

- RTL structure visualization.
- Introductory SDR architecture review.
- GHDL compile and simulation.
- Future replacement of the approximate NCO with a true sine ROM.
