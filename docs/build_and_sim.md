# Build and Simulation

## Requirements

- `make`
- `ghdl` with VHDL-2008 support
- Optional: `gtkwave` for waveform viewing

## Make Targets

```sh
make compile
```

Analyze all RTL and simulation files, then elaborate `tb_sdr_downsampler`.

```sh
make sim
```

Run the full testbench and write `sim/tb_sdr_downsampler.ghw`.

```sh
make run
```

Alias for `make sim`.

```sh
make wave
```

Open the generated waveform in GTKWave.

```sh
make artifacts
```

Regenerate the GHDL synthesized VHDL netlist artifact at
`generated/ghdl/sdr_downsampler_top_synth.vhd`.

```sh
make clean
```

Remove GHDL build artifacts and generated waveform files.

## Manual GHDL Flow

The Makefile wraps this command sequence:

```sh
ghdl -a --std=08 rtl/sdr_types_pkg.vhd \
  rtl/nco.vhd \
  rtl/mixer.vhd \
  rtl/low_pass_fir.vhd \
  rtl/decimator.vhd \
  rtl/sdr_downsampler_top.vhd \
  sim/tb_sdr_downsampler.vhd

ghdl -e --std=08 tb_sdr_downsampler
ghdl -r --std=08 tb_sdr_downsampler --wave=sim/tb_sdr_downsampler.ghw
```

## Expected Simulation Result

A passing simulation emits repeated `out_valid` report lines and finishes with:

```text
tb_sdr_downsampler completed successfully
simulation stopped @1525ns
```

## Waveform Tips

Useful signals to add to a GTKWave view:

- `clk`
- `rst`
- `adc_valid`
- `adc_sample`
- `phase_inc`
- `dut.nco_sin_sample`
- `dut.nco_cos_sample`
- `dut.mixer_i_sample`
- `dut.mixer_q_sample`
- `dut.fir_i_sample`
- `dut.fir_q_sample`
- `dut.decim_i_sample`
- `dut.decim_q_sample`
- `out_valid`
- `i_out`
- `q_out`

## Generated Structure Artifacts

The repository includes committed generated artifacts for design explorers:

| Artifact | Producer | Purpose |
| --- | --- | --- |
| `generated/ghdl/sdr_downsampler_top_synth.vhd` | `ghdl synth --std=08` | GHDL synthesized structural VHDL |
| `generated/ghdl/sdr_downsampler_hierarchy.json` | GHDL synthesis output plus source hierarchy extraction | Compact hierarchy and top-net summary |
| `manifest/design_manifest.json` | Source-authored project manifest | Blocks, ports, signals, docs links, and verification links |

Regenerate the synthesized netlist with:

```sh
make artifacts
```
