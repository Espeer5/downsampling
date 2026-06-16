# Interface Reference

## Shared Types

Defined in `rtl/sdr_types_pkg.vhd`.

| Name | Definition |
| --- | --- |
| `sample_t` | `signed(SAMPLE_WIDTH-1 downto 0)` |
| `phase_t` | `unsigned(PHASE_WIDTH-1 downto 0)` |
| `mixed_t` | `signed(MIXER_WIDTH-1 downto 0)` |
| `sample_array_t` | Unconstrained array of `sample_t` |

## Top-Level Entity

Entity: `sdr_downsampler_top`

| Port | Direction | Type | Description |
| --- | --- | --- | --- |
| `clk` | in | `std_logic` | System clock |
| `rst` | in | `std_logic` | Active-high synchronous reset |
| `adc_valid` | in | `std_logic` | Marks valid ADC input samples |
| `adc_sample` | in | `sample_t` | Signed real ADC sample |
| `phase_inc` | in | `phase_t` | NCO phase increment |
| `out_valid` | out | `std_logic` | Valid strobe for `i_out` and `q_out` |
| `i_out` | out | `sample_t` | Decimated in-phase output |
| `q_out` | out | `sample_t` | Decimated quadrature output |

## NCO

Entity: `nco`

| Port | Direction | Type | Description |
| --- | --- | --- | --- |
| `clk` | in | `std_logic` | System clock |
| `rst` | in | `std_logic` | Active-high synchronous reset |
| `phase_inc` | in | `phase_t` | Phase accumulator increment |
| `sin_out` | out | `sample_t` | Signed sine sample |
| `cos_out` | out | `sample_t` | Signed cosine sample |

## Mixer

Entity: `mixer`

| Port | Direction | Type | Description |
| --- | --- | --- | --- |
| `adc_sample` | in | `sample_t` | Real input sample |
| `nco_sin` | in | `sample_t` | NCO sine |
| `nco_cos` | in | `sample_t` | NCO cosine |
| `i_mixed` | out | `mixed_t` | `adc_sample * nco_cos` |
| `q_mixed` | out | `mixed_t` | `adc_sample * -nco_sin` |

## Low-Pass FIR

Entity: `low_pass_fir`

| Port | Direction | Type | Description |
| --- | --- | --- | --- |
| `clk` | in | `std_logic` | System clock |
| `rst` | in | `std_logic` | Active-high synchronous reset |
| `in_valid` | in | `std_logic` | Valid strobe for `sample_in` |
| `sample_in` | in | `mixed_t` | Mixer-width input sample |
| `out_valid` | out | `std_logic` | Valid strobe for `sample_out` |
| `sample_out` | out | `sample_t` | Filtered and scaled output sample |

## Decimator

Entity: `decimator`

| Port | Direction | Type | Description |
| --- | --- | --- | --- |
| `clk` | in | `std_logic` | System clock |
| `rst` | in | `std_logic` | Active-high synchronous reset |
| `in_valid` | in | `std_logic` | Valid strobe for `sample_in` |
| `sample_in` | in | `sample_t` | Filtered input sample |
| `out_valid` | out | `std_logic` | Valid strobe for kept samples |
| `sample_out` | out | `sample_t` | Decimated output sample |

