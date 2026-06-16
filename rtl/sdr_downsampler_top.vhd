library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.sdr_types_pkg.all;

entity sdr_downsampler_top is
  port (
    clk        : in  std_logic;
    rst        : in  std_logic;

    adc_valid  : in  std_logic;
    adc_sample : in  sample_t;

    phase_inc  : in  phase_t;

    out_valid  : out std_logic;
    i_out      : out sample_t;
    q_out      : out sample_t
  );
end entity;

architecture rtl of sdr_downsampler_top is
  signal nco_sin_sample       : sample_t := (others => '0');
  signal nco_cos_sample       : sample_t := (others => '0');

  signal mixer_i_sample       : mixed_t := (others => '0');
  signal mixer_q_sample       : mixed_t := (others => '0');

  signal fir_i_valid          : std_logic := '0';
  signal fir_q_valid          : std_logic := '0';
  signal fir_i_sample         : sample_t := (others => '0');
  signal fir_q_sample         : sample_t := (others => '0');

  signal decim_i_valid        : std_logic := '0';
  signal decim_q_valid        : std_logic := '0';
  signal decim_i_sample       : sample_t := (others => '0');
  signal decim_q_sample       : sample_t := (others => '0');
  signal combined_out_valid   : std_logic := '0';
begin
  u_nco : entity work.nco
    port map (
      clk       => clk,
      rst       => rst,
      phase_inc => phase_inc,
      sin_out   => nco_sin_sample,
      cos_out   => nco_cos_sample
    );

  u_mixer : entity work.mixer
    port map (
      adc_sample => adc_sample,
      nco_sin    => nco_sin_sample,
      nco_cos    => nco_cos_sample,
      i_mixed    => mixer_i_sample,
      q_mixed    => mixer_q_sample
    );

  u_fir_i : entity work.low_pass_fir
    port map (
      clk        => clk,
      rst        => rst,
      in_valid   => adc_valid,
      sample_in  => mixer_i_sample,
      out_valid  => fir_i_valid,
      sample_out => fir_i_sample
    );

  u_fir_q : entity work.low_pass_fir
    port map (
      clk        => clk,
      rst        => rst,
      in_valid   => adc_valid,
      sample_in  => mixer_q_sample,
      out_valid  => fir_q_valid,
      sample_out => fir_q_sample
    );

  u_decimator_i : entity work.decimator
    port map (
      clk        => clk,
      rst        => rst,
      in_valid   => fir_i_valid,
      sample_in  => fir_i_sample,
      out_valid  => decim_i_valid,
      sample_out => decim_i_sample
    );

  u_decimator_q : entity work.decimator
    port map (
      clk        => clk,
      rst        => rst,
      in_valid   => fir_q_valid,
      sample_in  => fir_q_sample,
      out_valid  => decim_q_valid,
      sample_out => decim_q_sample
    );

  combined_out_valid <= decim_i_valid and decim_q_valid;

  out_valid <= combined_out_valid;
  i_out     <= decim_i_sample;
  q_out     <= decim_q_sample;
end architecture;
