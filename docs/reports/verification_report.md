# Verification Report

## Scope

Verification currently covers:

- VHDL-2008 analysis with GHDL.
- Elaboration of `tb_sdr_downsampler`.
- Deterministic simulation through the provided testbench.
- Exact comparison of all expected decimated I/Q output samples.
- Exact assertion of the expected output count.

The golden output table is committed at
`sim/golden/tb_sdr_downsampler_golden.csv`.

## Testbench

File: `sim/tb_sdr_downsampler.vhd`

The testbench:

- Generates a 10 ns clock.
- Holds synchronous reset active for five clock periods.
- Applies a fixed `phase_inc` value.
- Drives a 128-sample repeating signed tone pattern.
- Monitors and reports `i_out` and `q_out` whenever `out_valid = '1'`.
- Fails if any `i_out` or `q_out` sample differs from the golden sequence.
- Fails if the number of output samples differs from the expected count.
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

## Verified Path Metadata

Machine-readable verification metadata is committed at
`sim/golden/verified_paths.json`.

Currently verified paths:

| Path ID | Status | Evidence |
| --- | --- | --- |
| `adc_to_i_out` | verified | 32 asserted golden `i_out` samples |
| `adc_to_q_out` | verified | 32 asserted golden `q_out` samples |
| `valid_to_out_valid` | verified | Expected output count asserted as 32 |

Paths marked as structural-only or untested include NCO frequency accuracy, FIR
frequency response, intermittent `adc_valid`, and midstream reset behavior.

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
