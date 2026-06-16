# Verification Report

## Scope

Verification currently covers:

- VHDL-2008 analysis with GHDL.
- Elaboration of `tb_sdr_downsampler`.
- Deterministic simulation through the provided testbench.
- Basic liveness assertion that at least one decimated output is produced.

The testbench is not yet a golden-vector numerical test.

## Testbench

File: `sim/tb_sdr_downsampler.vhd`

The testbench:

- Generates a 10 ns clock.
- Holds synchronous reset active for five clock periods.
- Applies a fixed `phase_inc` value.
- Drives a 128-sample repeating signed tone pattern.
- Monitors and reports `i_out` and `q_out` whenever `out_valid = '1'`.
- Fails if no decimated output sample appears.
- Stops cleanly with `std.env.stop`.

## Command

```sh
make clean && make sim
```

Equivalent GHDL sequence:

```sh
ghdl -a --std=08 rtl/sdr_types_pkg.vhd rtl/nco.vhd rtl/mixer.vhd \
  rtl/low_pass_fir.vhd rtl/decimator.vhd rtl/sdr_downsampler_top.vhd \
  sim/tb_sdr_downsampler.vhd
ghdl -e --std=08 tb_sdr_downsampler
ghdl -r --std=08 tb_sdr_downsampler --wave=sim/tb_sdr_downsampler.ghw
```

## Latest Known Result

Environment:

```text
GHDL 6.0.0 (Dunoon edition)
VHDL standard: --std=08
```

Result:

```text
tb_sdr_downsampler completed successfully
simulation stopped @1525ns
```

Representative output samples:

```text
@105ns:  I=-88    Q=3
@145ns:  I=2044   Q=-69
@185ns:  I=6715   Q=-437
@225ns:  I=1461   Q=34
@265ns:  I=-5845  Q=1328
```

## Generated Artifacts

The simulation can generate:

| Artifact | Description |
| --- | --- |
| `work-obj08.cf` | GHDL work library metadata |
| `*.o` | GHDL object files |
| `tb_sdr_downsampler` | Elaborated simulation executable |
| `sim/tb_sdr_downsampler.ghw` | GHDL waveform |

These files are ignored by `.gitignore`.

## Future Verification Improvements

Recommended next steps:

- Add a Python or VHDL golden reference for expected I/Q output samples.
- Check exact decimation cadence with assertions.
- Add reset-in-the-middle simulation.
- Add tests with intermittent `adc_valid`.
- Add bounds checks for FIR scaling and truncation behavior.
- Add a waveform save configuration for common debug signals.

