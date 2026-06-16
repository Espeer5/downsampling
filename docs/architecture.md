# Architecture

## Purpose

The design implements a simple digital downsampler for software-defined radio
experiments. A real ADC input stream is mixed with an NCO-generated local
oscillator, split into I/Q channels, filtered, and decimated.

The project is intentionally direct:

- One VHDL entity per major DSP block.
- Top-level instance names match the conceptual diagram.
- Intermediate signals are named for waveform and graph extraction.
- Arithmetic is fixed-point and explicit.

## Top-Level Data Flow

```text
phase_inc -> NCO -> sine/cosine
adc_sample + sine/cosine -> Mixer -> I/Q mixed samples
I/Q mixed samples -> FIR filters -> filtered I/Q samples
filtered I/Q samples -> Decimators -> i_out/q_out/out_valid
```

## Clocking and Reset

All sequential RTL blocks use `clk` and an active-high synchronous `rst`.

The mixer is combinational. It responds directly to `adc_sample`, `nco_sin`,
and `nco_cos`.

## Valid Propagation

`adc_valid` drives both FIR instances. Each FIR emits one valid output for each
valid input. Each decimator emits one valid output for every `DECIM_FACTOR`
valid FIR samples. The top-level `out_valid` is the logical AND of the I and Q
decimator valid signals.

Because the I and Q paths have identical control logic, their decimator valid
signals remain aligned.

## Blocks

### NCO

File: `rtl/nco.vhd`

The NCO contains a `PHASE_WIDTH` accumulator. On each clock cycle outside reset:

```text
phase_acc <= phase_acc + phase_inc
```

The upper `LUT_BITS` bits form `lut_addr`. Cosine is produced by adding a
quarter-cycle offset to the sine address:

```text
cos_lut_addr <= lut_addr + QUARTER_CYCLE
```

The current implementation uses a small synthesizable triangular sine
approximation in `sine_lut`. This keeps the design compact and readable. A true
ROM lookup table can replace the function later without changing downstream
interfaces.

### Mixer

File: `rtl/mixer.vhd`

The mixer creates baseband I/Q products:

```text
i_product = adc_sample * nco_cos
q_product = adc_sample * -nco_sin
```

The output type is `mixed_t`, a signed 32-bit value.

### Low-Pass FIR

File: `rtl/low_pass_fir.vhd`

Each FIR maintains a 16-sample delay line of mixer-width samples. On each valid
input, the block shifts the delay line, multiplies each tap by a fixed
coefficient, accumulates the products, scales the result, and truncates back to
`sample_t`.

The coefficient set is symmetric and sums to 256, matching `COEFF_SHIFT = 8`.
The FIR also shifts by `SAMPLE_WIDTH - 1` to account for the Q1.15-style NCO
multiply scale.

### Decimator

File: `rtl/decimator.vhd`

The decimator increments a counter on each valid input sample. When the counter
reaches `DECIM_FACTOR - 1`, the sample is emitted and the counter resets.

### Top-Level Integration

File: `rtl/sdr_downsampler_top.vhd`

The top-level architecture instantiates:

- `u_nco`
- `u_mixer`
- `u_fir_i`
- `u_fir_q`
- `u_decimator_i`
- `u_decimator_q`

Named internal signals include:

- `nco_sin_sample`
- `nco_cos_sample`
- `mixer_i_sample`
- `mixer_q_sample`
- `fir_i_sample`
- `fir_q_sample`
- `decim_i_sample`
- `decim_q_sample`
- `combined_out_valid`

These names are intended to be useful in waveform viewers and graph extraction
tools.

