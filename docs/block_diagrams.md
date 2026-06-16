# Block Diagrams

## System Block Diagram

```mermaid
flowchart TD
  phase_inc["phase_inc"] --> nco["NCO<br/>sine/cos"]
  nco --> mixer["Mixer<br/>I/Q split"]

  adc_sample["adc_sample"] --> mixer
  adc_valid["adc_valid"] --> fir_i
  adc_valid --> fir_q

  mixer --> fir_i["Low-pass FIR<br/>I path"]
  mixer --> fir_q["Low-pass FIR<br/>Q path"]

  fir_i --> decim_i["Decimator<br/>I path"]
  fir_q --> decim_q["Decimator<br/>Q path"]

  decim_i --> i_out["i_out"]
  decim_q --> q_out["q_out"]
  decim_i --> out_valid["out_valid"]
  decim_q --> out_valid
```

ASCII reference:

```text
                  +------------+
phase_inc ------->|    NCO     |
                  | sine/cos   |
                  +-----+------+
                        |
                        v
adc_sample ------->+------------+
adc_valid  ------->|   Mixer    |
                   | I/Q split  |
                   +-----+------+
                         |
             +-----------+-----------+
             v                       v
       +------------+          +------------+
       | Low-pass   |          | Low-pass   |
       | FIR - I    |          | FIR - Q    |
       +-----+------+          +-----+------+
             v                       v
       +------------+          +------------+
       | Decimator  |          | Decimator  |
       | I path     |          | Q path     |
       +-----+------+          +-----+------+
             v                       v
           i_out                   q_out
                     out_valid
```

## Top-Level Instance Diagram

```mermaid
flowchart LR
  adc_sample["adc_sample"] --> u_mixer["u_mixer:mixer"]
  phase_inc["phase_inc"] --> u_nco["u_nco:nco"]
  u_nco -- "nco_sin_sample<br/>nco_cos_sample" --> u_mixer

  u_mixer -- "mixer_i_sample" --> u_fir_i["u_fir_i:low_pass_fir"]
  u_mixer -- "mixer_q_sample" --> u_fir_q["u_fir_q:low_pass_fir"]

  adc_valid["adc_valid"] --> u_fir_i
  adc_valid --> u_fir_q

  u_fir_i -- "fir_i_sample / fir_i_valid" --> u_decimator_i["u_decimator_i:decimator"]
  u_fir_q -- "fir_q_sample / fir_q_valid" --> u_decimator_q["u_decimator_q:decimator"]

  u_decimator_i -- "decim_i_sample" --> i_out["i_out"]
  u_decimator_q -- "decim_q_sample" --> q_out["q_out"]
  u_decimator_i -- "decim_i_valid" --> valid_and["combined_out_valid"]
  u_decimator_q -- "decim_q_valid" --> valid_and
  valid_and --> out_valid["out_valid"]
```

## Valid Timing Sketch

With `DECIM_FACTOR = 4` and continuous valid input, the decimator emits one
output every fourth valid FIR sample.

```text
adc_valid:       1 1 1 1 1 1 1 1 1 1 1 1
fir_*_valid:     1 1 1 1 1 1 1 1 1 1 1 1
decim_*_valid:   0 0 0 1 0 0 0 1 0 0 0 1
```

The first decimated output occurs after reset release and four valid FIR input
events. The testbench reports the first `out_valid` event at 105 ns.

